import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/shared_widgets.dart';
import 'core/providers/user_provider.dart';
import 'core/providers/content_provider.dart';
import 'core/services/storage_service.dart';
import 'features/splash/splash_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/language_select/lang_select_screen.dart';
import 'features/auth/auth_screen.dart';
import 'features/home/home_tab.dart';
import 'features/learn/learn_tab.dart';
import 'features/morni/morni_tab.dart';
import 'features/social/social_tab.dart';
import 'features/me/me_tab.dart';

class DesiDictionaryApp extends StatelessWidget {
  const DesiDictionaryApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'The Desi Dictionary',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.theme,
    home: const _Root(),
  );
}

// ── Root navigator: manages app flow state ────────────────────
enum _Screen { splash, onboarding, langSelect, auth, app, langSwitch }

class _Root extends StatefulWidget {
  const _Root();
  @override State<_Root> createState() => _RootState();
}

class _RootState extends State<_Root> {
  _Screen _screen = _Screen.splash;
  String _path = 'speak';
  String _langCode = 'hi';
  String _langName = 'Hindi';

  @override
  void initState() {
    super.initState();
    // Check if user is already saved
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<UserProvider>().user;
      if (user != null) {
        context.read<ContentProvider>().setLanguage(user.langCode);
        setState(() => _screen = _Screen.app);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    if (user != null && _screen == _Screen.app) {
      return _AppShell(key: ValueKey(user.langCode));
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds:380),
      child: switch (_screen) {
        _Screen.splash => SplashScreen(
          key: const ValueKey('splash'),
          onDone: _afterSplash,
        ),
        _Screen.onboarding => OnboardingScreen(
          key: const ValueKey('onboarding'),
          onNext: (path) => setState(() { _path = path; _screen = _Screen.langSelect; }),
        ),
        _Screen.langSelect => LangSelectScreen(
          key: const ValueKey('langselect'),
          onNext: (lang) => setState((){
            _langCode = lang['code'] as String;
            _langName = lang['name'] as String;
            _screen = _Screen.auth;
          }),
        ),
        _Screen.langSwitch => LangSelectScreen(
          key: const ValueKey('langswitch'),
          backTo: () => setState(() => _screen = _Screen.app),
          onNext: (lang) async {
            await context.read<UserProvider>().switchLang(lang['code'] as String, lang['name'] as String);
            context.read<ContentProvider>().setLanguage(lang['code'] as String);
            if (mounted) setState(() => _screen = _Screen.app);
          },
        ),
        _Screen.auth => AuthScreen(
          key: const ValueKey('auth'),
          langCode: _langCode, langName: _langName, path: _path,
        ),
        _ => const SizedBox.shrink(),
      },
    );
  }

  void _afterSplash() {
    final seenOnboarding = StorageService.hasSeenOnboarding();
    setState(() => _screen = seenOnboarding ? _Screen.langSelect : _Screen.onboarding);
  }
}

// ── App shell with bottom nav ─────────────────────────────────
class _AppShell extends StatefulWidget {
  const _AppShell({super.key});
  @override State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _tab = 0;

  void _switchLang() {
    setState(() {}); // handled at root level via UserProvider
    // Trigger the root to go to lang switch
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => Scaffold(backgroundColor: AppTheme.ivory,
        body: LangSelectScreen(
          onNext: (lang) async {
            await context.read<UserProvider>().switchLang(lang['code'] as String, lang['name'] as String);
            context.read<ContentProvider>().setLanguage(lang['code'] as String);
            if (mounted) Navigator.pop(context);
          },
          backTo: () => Navigator.pop(context),
        )),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.ivory,
      body: IndexedStack(
        index: _tab,
        children: [
          HomeTab(goLearn: ()=>setState(()=>_tab=1), goMorni: ()=>setState(()=>_tab=2), goMe: ()=>setState(()=>_tab=4)),
          const LearnTab(),
          const MorniTab(),
          const SocialTab(),
          MeTab(onLangSwitch: _switchLang),
        ],
      ),
      bottomNavigationBar: _BottomNav(tab:_tab, onTap:(i)=>setState(()=>_tab=i)),
    );
  }
}

// ── Bottom nav ────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int tab;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.tab, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(top: BorderSide(color: AppTheme.border, width: 1)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0,-3))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: [
              _NavItem(idx:0, label:'Home',    iconType:DesiIconType.home,    cur:tab, onTap:onTap),
              _NavItem(idx:1, label:'Learn',   iconType:DesiIconType.book,    cur:tab, onTap:onTap),
              // Centre Morni featured button
              _MorniNavBtn(active:tab==2, onTap:()=>onTap(2)),
              _NavItem(idx:3, label:'Together',iconType:DesiIconType.lotus,   cur:tab, onTap:onTap),
              _NavItem(idx:4, label:'Me',      iconType:DesiIconType.person,  cur:tab, onTap:onTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int idx, cur; final String label; final DesiIconType iconType; final ValueChanged<int> onTap;
  const _NavItem({required this.idx,required this.label,required this.iconType,required this.cur,required this.onTap});
  @override
  Widget build(BuildContext context) {
    final active = cur == idx;
    return Expanded(child: GestureDetector(
      onTap: () => onTap(idx),
      behavior: HitTestBehavior.opaque,
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children:[
        AnimatedContainer(duration: const Duration(milliseconds:200),
          child: DesiIcon(type:iconType, size:22,
            color:active?AppTheme.red:AppTheme.textFaint,
            fillColor:active?AppTheme.red.withOpacity(0.12):Colors.transparent)),
        const SizedBox(height:3),
        Text(label, style:AppTheme.body(9, color:active?AppTheme.red:AppTheme.textFaint, fw:active?FontWeight.w700:FontWeight.w500)),
      ]),
    ));
  }
}

class _MorniNavBtn extends StatelessWidget {
  final bool active; final VoidCallback onTap;
  const _MorniNavBtn({required this.active, required this.onTap});
  @override
  Widget build(BuildContext context) => SizedBox(width:72,
    child: GestureDetector(onTap:onTap,
      child:Column(mainAxisAlignment:MainAxisAlignment.center, children:[
        AnimatedContainer(duration:const Duration(milliseconds:200),
          width:48, height:48,
          decoration:BoxDecoration(
            gradient: active ? const LinearGradient(colors:[AppTheme.red,AppTheme.redD], begin:Alignment.topLeft, end:Alignment.bottomRight)
              : const LinearGradient(colors:[Color(0xFF1C0800), Color(0xFF3A1005)]),
            shape: BoxShape.circle,
            boxShadow:[BoxShadow(color:(active?AppTheme.red:const Color(0xFF1C0800)).withOpacity(0.45), blurRadius:18, offset:const Offset(0,-2))],
          ),
          child:Center(child:DesiIcon(type:DesiIconType.peacock, size:26, color:Colors.white, fillColor:Colors.white.withOpacity(0.12)))),
        const SizedBox(height:3),
        Text('Morni', style:AppTheme.body(9, color:active?AppTheme.red:AppTheme.textFaint, fw:active?FontWeight.w700:FontWeight.w500)),
      ]),
    ));
}

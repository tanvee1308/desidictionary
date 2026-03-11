import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';

class OnboardingScreen extends StatefulWidget {
  final ValueChanged<String> onNext; // path: 'speak' | 'full'
  const OnboardingScreen({super.key, required this.onNext});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> with SingleTickerProviderStateMixin {
  String _path = 'speak';
  late AnimationController _ctrl;
  late Animation<double> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync:this, duration:const Duration(milliseconds:680));
    _slide = Tween<double>(begin:0.06, end:0.0).animate(CurvedAnimation(parent:_ctrl, curve:Curves.easeOut));
    _ctrl.forward();
  }

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _slide,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _slide.value * MediaQuery.of(context).size.height),
        child: child,
      ),
      child: Scaffold(
        backgroundColor: AppTheme.ivory,
        body: Column(children: [
          // ── Header ──────────────────────────────────────────
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors:[AppTheme.red, AppTheme.redD], begin:Alignment.topLeft, end:Alignment.bottomRight),
            ),
            child: Stack(children: [
              Positioned.fill(child: DotBg(color:Colors.white, child:const SizedBox.expand())),
              Positioned(top:-30, right:-24, child: Opacity(opacity:0.08,
                child: DesiIcon(type:DesiIconType.peacock, size:200, color:Colors.white, fillColor:Colors.white.withOpacity(0.05)))),
              SafeArea(bottom:false, child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 22, 28, 52),
                child: Column(crossAxisAlignment:CrossAxisAlignment.start, children: [
                  DesiIcon(type:DesiIconType.peacock, size:44, color:Colors.white, fillColor:Colors.white.withOpacity(0.15)),
                  const SizedBox(height:20),
                  Text.rich(TextSpan(children:[
                    TextSpan(text:'Learn your\n', style:AppTheme.display(36, color:Colors.white)),
                    TextSpan(text:'heritage ', style:AppTheme.display(36, color:const Color(0xFFFFD060))),
                    TextSpan(text:'language', style:AppTheme.display(36, color:Colors.white)),
                  ])),
                  const SizedBox(height:10),
                  Text('No script barrier. No pressure.\nJust your language, your way.',
                    style:AppTheme.body(14, color:Colors.white.withOpacity(0.5), height:1.7)),
                ]),
              )),
            ]),
          ),

          // ── Curves join ────────────────────────────────────
          Container(
            height: 28, color: AppTheme.ivory,
            child: Stack(children:[
              Positioned(top:0,left:0,right:0, child:Container(height:28, decoration:BoxDecoration(
                color: AppTheme.redD,
                borderRadius: const BorderRadius.only(bottomLeft:Radius.circular(32), bottomRight:Radius.circular(32)),
              ))),
            ]),
          ),

          // ── Path picker ─────────────────────────────────────
          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 10, 24, 40),
            child: Column(children: [
              Text('HOW DO YOU WANT TO LEARN?',
                style: AppTheme.body(10, color:AppTheme.textFaint, fw:FontWeight.w700, letterSpacing:1.5)),
              const SizedBox(height:16),
              _PathCard(
                id:'speak',
                iconType: DesiIconType.diya,
                title:'Speaking First',
                sub:'Transliteration always front and centre. Script visible when you\'re ready. Perfect for reconnecting.',
                badge:'Most popular',
                badgeColor: AppTheme.saffron,
                bg: AppTheme.saffronP,
                selected: _path=='speak',
                onTap: () => setState(() => _path='speak'),
              ),
              const SizedBox(height:12),
              _PathCard(
                id:'full',
                iconType: DesiIconType.book,
                title:'Full Immersion',
                sub:'Script, transliteration, culture and speaking together — the complete heritage journey.',
                badge:'Comprehensive',
                badgeColor: AppTheme.teal,
                bg: AppTheme.tealP,
                selected: _path=='full',
                onTap: () => setState(() => _path='full'),
              ),
              const SizedBox(height:30),
              // Stats row
              Row(children:[
                _StatPill(icon:DesiIconType.lotus, label:'40 Stages'),
                const SizedBox(width:8),
                _StatPill(icon:DesiIconType.elephant, label:'5 Languages'),
                const SizedBox(width:8),
                _StatPill(icon:DesiIconType.star8, label:'8,000 Phrases'),
              ]),
              const SizedBox(height:28),
              PBtn(
                text: 'Choose My Language',
                onTap: () => widget.onNext(_path),
                trailing: DesiIcon(type:DesiIconType.arrow, size:18, color:AppTheme.white),
              ),
            ]),
          )),
        ]),
      ),
    );
  }
}

class _PathCard extends StatelessWidget {
  final String id, title, sub, badge;
  final DesiIconType iconType;
  final Color badgeColor, bg;
  final bool selected;
  final VoidCallback onTap;
  const _PathCard({required this.id, required this.iconType, required this.title, required this.sub,
    required this.badge, required this.badgeColor, required this.bg, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds:200),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color:selected?AppTheme.red:AppTheme.border, width:selected?2.0:1.5),
        boxShadow: selected ? [BoxShadow(color:AppTheme.red.withOpacity(0.13), blurRadius:20, offset:const Offset(0,5))] : [],
      ),
      child: Row(crossAxisAlignment:CrossAxisAlignment.start, children:[
        Container(width:52,height:52, decoration:BoxDecoration(color:bg, borderRadius:BorderRadius.circular(16)),
          child:Center(child:DesiIcon(type:iconType, size:28, color:badgeColor, fillColor:badgeColor.withOpacity(0.2)))),
        const SizedBox(width:14),
        Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
          Row(children:[
            Expanded(child:Text(title, style:AppTheme.display(17, color:AppTheme.textDark))),
            DTag(text:badge, color:badgeColor),
          ]),
          const SizedBox(height:5),
          Text(sub, style:AppTheme.body(12, color:AppTheme.textLight, height:1.65)),
        ])),
      ]),
    ),
  );
}

class _StatPill extends StatelessWidget {
  final DesiIconType icon;
  final String label;
  const _StatPill({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Expanded(child: Container(
    padding: const EdgeInsets.symmetric(horizontal:10, vertical:9),
    decoration: BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(12), border:Border.all(color:AppTheme.border)),
    child: Row(mainAxisAlignment:MainAxisAlignment.center, children:[
      DesiIcon(type:icon, size:16, color:AppTheme.red),
      const SizedBox(width:5),
      Text(label, style:AppTheme.body(10, color:AppTheme.textMid, fw:FontWeight.w700)),
    ]),
  ));
}

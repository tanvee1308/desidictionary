import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';

class AuthScreen extends StatefulWidget {
  final String langCode, langName, path;
  const AuthScreen({super.key, required this.langCode, required this.langName, required this.path});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _name  = TextEditingController();
  final _email = TextEditingController();
  final _pw    = TextEditingController();
  String? _err;

  void _submit() {
    if (_name.text.trim().isEmpty) { setState(() => _err = 'Tell Morni what to call you'); return; }
    context.read<UserProvider>().signIn(UserState(
      name: _name.text.trim(), email: _email.text.trim(),
      langCode: widget.langCode, langName: widget.langName, path: widget.path,
      words: 0,
    ));
  }

  InputDecoration _dec(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: AppTheme.body(14, color:AppTheme.textFaint),
    filled: true, fillColor: AppTheme.white,
    border: OutlineInputBorder(borderRadius:BorderRadius.circular(15), borderSide:const BorderSide(color:AppTheme.border, width:1.5)),
    enabledBorder: OutlineInputBorder(borderRadius:BorderRadius.circular(15), borderSide:const BorderSide(color:AppTheme.border, width:1.5)),
    focusedBorder: OutlineInputBorder(borderRadius:BorderRadius.circular(15), borderSide:const BorderSide(color:AppTheme.red, width:2)),
    contentPadding: const EdgeInsets.symmetric(horizontal:16, vertical:15),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.ivory,
      body: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(26,28,26,40),
        child: Column(children: [
          // Logo
          DesiIcon(type:DesiIconType.peacock, size:56, color:AppTheme.red, fillColor:AppTheme.red.withOpacity(0.1)),
          const SizedBox(height:14),
          Text('the desi dictionary', style:AppTheme.display(24, color:AppTheme.red)),
          Text('Your progress will be saved across sessions', style:AppTheme.body(13, color:AppTheme.textLight)),
          const SizedBox(height:6),
          // Selected language tag
          DTag(text:widget.langName, color:stageColor('8C1A38')),
          const SizedBox(height:16),
          const DDivider(),
          const SizedBox(height:16),

          // Fields
          _fieldLabel('What should Morni call you?'),
          const SizedBox(height:6),
          TextField(controller:_name, style:AppTheme.body(15, color:AppTheme.textDark), decoration:_dec('Your name or nickname')),
          const SizedBox(height:14),
          _fieldLabel('Email (optional — to sync across devices)'),
          const SizedBox(height:6),
          TextField(controller:_email, keyboardType:TextInputType.emailAddress, style:AppTheme.body(15, color:AppTheme.textDark), decoration:_dec('your@email.com')),
          const SizedBox(height:14),
          _fieldLabel('Password'),
          const SizedBox(height:6),
          TextField(controller:_pw, obscureText:true, style:AppTheme.body(15, color:AppTheme.textDark), decoration:_dec('Create a password')),

          if (_err != null) ...[
            const SizedBox(height:12),
            Container(padding:const EdgeInsets.all(12), decoration:BoxDecoration(color:AppTheme.red.withOpacity(0.09), borderRadius:BorderRadius.circular(10)),
              child:Text(_err!, style:AppTheme.body(12, color:AppTheme.red))),
          ],
          const SizedBox(height:22),
          PBtn(text:'Begin My Journey', onTap:_submit, trailing:DesiIcon(type:DesiIconType.lotus, size:20, color:AppTheme.white)),
          const SizedBox(height:16),

          // Divider
          Row(children:[Expanded(child:Container(height:1,color:AppTheme.border)), Padding(padding:const EdgeInsets.symmetric(horizontal:12), child:Text('or', style:AppTheme.body(12, color:AppTheme.textFaint))), Expanded(child:Container(height:1,color:AppTheme.border))]),
          const SizedBox(height:14),

          // Social (stub)
          _SocialBtn(label:'Continue with Apple', icon:DesiIconType.star8, onTap:_submit),
          const SizedBox(height:10),
          _SocialBtn(label:'Continue with Google', icon:DesiIconType.chakra, onTap:_submit),
        ]),
      )),
    );
  }

  Widget _fieldLabel(String t) => Align(alignment:Alignment.centerLeft,
    child:Text(t.toUpperCase(), style:AppTheme.body(10, color:AppTheme.textLight, fw:FontWeight.w700, letterSpacing:0.8)));
}

class _SocialBtn extends StatelessWidget {
  final String label;
  final DesiIconType icon;
  final VoidCallback onTap;
  const _SocialBtn({required this.label, required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width:double.infinity, padding:const EdgeInsets.symmetric(vertical:14),
      decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(15), border:Border.all(color:AppTheme.border, width:1.5)),
      child:Row(mainAxisAlignment:MainAxisAlignment.center, children:[
        DesiIcon(type:icon, size:18, color:AppTheme.textMid),
        const SizedBox(width:10),
        Text(label, style:AppTheme.body(14, color:AppTheme.textMid, fw:FontWeight.w600)),
      ]),
    ),
  );
}

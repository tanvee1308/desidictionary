import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';

const _kLangs = [
  {'code':'hi','name':'Hindi',   'native':'हिन्दी', 'greeting':'Namaste',      'colorHex':'8C1A38', 'icon':DesiIconType.lotus},
  {'code':'mr','name':'Marathi', 'native':'मराठी',  'greeting':'Namaskar',     'colorHex':'5B3FA0', 'icon':DesiIconType.elephant},
  {'code':'gu','name':'Gujarati','native':'ગુજરાતી','greeting':'Kem cho',      'colorHex':'006858', 'icon':DesiIconType.mango},
  {'code':'pa','name':'Punjabi', 'native':'ਪੰਜਾਬੀ', 'greeting':'Sat Sri Akal', 'colorHex':'1B4080', 'icon':DesiIconType.chakra},
  {'code':'ur','name':'Urdu',    'native':'اردو',   'greeting':'Adaab',        'colorHex':'7C2D12', 'icon':DesiIconType.moon},
];

class LangSelectScreen extends StatefulWidget {
  final ValueChanged<Map<String, dynamic>> onNext;
  final VoidCallback? backTo;
  const LangSelectScreen({super.key, required this.onNext, this.backTo});
  @override
  State<LangSelectScreen> createState() => _LangSelectScreenState();
}

class _LangSelectScreenState extends State<LangSelectScreen> {
  String _sel = 'hi';

  @override
  Widget build(BuildContext context) {
    final selLang = _kLangs.firstWhere((l) => l['code'] == _sel);
    return Scaffold(
      backgroundColor: AppTheme.ivory,
      body: SafeArea(
        child: Column(children: [
          // Top bar
          Padding(
            padding: const EdgeInsets.fromLTRB(24,18,24,0),
            child: Row(children: [
              if (widget.backTo != null) ...[
                GestureDetector(
                  onTap: widget.backTo,
                  child: Container(width:38,height:38, decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(13), border:Border.all(color:AppTheme.border, width:1.5)),
                    child:Center(child:DesiIcon(type:DesiIconType.arrow, size:18, color:AppTheme.textMid))),
                ),
                const SizedBox(width:14),
              ],
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                Text('Which language', style:AppTheme.display(26, color:AppTheme.textDark)),
                Text('speaks to you?', style:AppTheme.display(26, color:AppTheme.red)),
              ])),
            ]),
          ),
          const SizedBox(height:6),
          Padding(padding:const EdgeInsets.symmetric(horizontal:24),
            child:Text('Start with one — you can add more later', style:AppTheme.body(13, color:AppTheme.textLight))),
          const SizedBox(height:18),

          // Language grid
          Expanded(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:20),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:2, mainAxisSpacing:11, crossAxisSpacing:11, childAspectRatio:0.9,
              ),
              itemCount: _kLangs.length == 4 ? 4 : 4, // show 4 in grid, urdu below
              itemBuilder: (_, i) {
                if (i >= 4) return const SizedBox();
                final lang = _kLangs[i];
                return _LangCard(lang:lang, selected:_sel==lang['code'], onTap:() => setState(()=>_sel=lang['code'] as String));
              },
            ),
          )),

          // Urdu — full width
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            child: _LangCardWide(lang:_kLangs[4], selected:_sel=='ur', onTap:() => setState(()=>_sel='ur')),
          ),

          // Coming soon
          Padding(padding:const EdgeInsets.only(bottom:10),
            child:Text('Tamil · Telugu · Bengali — coming soon', style:AppTheme.body(12, color:AppTheme.textFaint))),

          // CTA
          Padding(
            padding: const EdgeInsets.fromLTRB(20,6,20,28),
            child: PBtn(
              text: 'Start with ${selLang['name']}',
              onTap: () => widget.onNext(selLang),
              trailing: DesiIcon(type:selLang['icon'] as DesiIconType, size:20, color:AppTheme.white),
            ),
          ),
        ]),
      ),
    );
  }
}

class _LangCard extends StatelessWidget {
  final Map<String,dynamic> lang;
  final bool selected;
  final VoidCallback onTap;
  const _LangCard({required this.lang, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final c = stageColor(lang['colorHex'] as String);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds:200),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors:[c, Color.lerp(c, Colors.black, 0.25)!], begin:Alignment.topLeft, end:Alignment.bottomRight),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color:selected?Colors.white.withOpacity(0.9):Colors.transparent, width:2.5),
          boxShadow: selected ? [BoxShadow(color:c.withOpacity(0.5), blurRadius:20, offset:const Offset(0,6))] : [],
        ),
        child: Stack(children:[
          // Icon watermark
          Positioned(top:8,right:8, child:Opacity(opacity:0.18,
            child:DesiIcon(type:lang['icon'] as DesiIconType, size:64, color:Colors.white))),
          // Checkmark
          if (selected) Positioned(top:12,right:12,
            child:Container(width:22,height:22, decoration:BoxDecoration(color:Colors.white, shape:BoxShape.circle),
              child:Center(child:Icon(Icons.check_rounded, size:14, color:c)))),
          // Text
          Positioned(bottom:0,left:0,right:0, child:Padding(
            padding:const EdgeInsets.all(16),
            child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
              Text(lang['native'] as String, style:const TextStyle(fontSize:22, fontWeight:FontWeight.w700, color:Colors.white)),
              const SizedBox(height:4),
              Text(lang['name'] as String, style:AppTheme.body(12, color:Colors.white.withOpacity(0.85), fw:FontWeight.w600)),
              Text(lang['greeting'] as String, style:AppTheme.body(10, color:Colors.white.withOpacity(0.5))),
            ]),
          )),
        ]),
      ),
    );
  }
}

class _LangCardWide extends StatelessWidget {
  final Map<String,dynamic> lang;
  final bool selected;
  final VoidCallback onTap;
  const _LangCardWide({required this.lang, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final c = stageColor(lang['colorHex'] as String);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds:200),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors:[c, Color.lerp(c, Colors.black, 0.22)!]),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color:selected?Colors.white.withOpacity(0.85):Colors.transparent, width:2.5),
          boxShadow: selected ? [BoxShadow(color:c.withOpacity(0.4), blurRadius:18, offset:const Offset(0,5))] : [],
        ),
        child: Row(children:[
          Opacity(opacity:0.35, child:DesiIcon(type:lang['icon'] as DesiIconType, size:48, color:Colors.white)),
          const SizedBox(width:14),
          Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
            Text(lang['native'] as String, style:const TextStyle(fontSize:28, fontWeight:FontWeight.w700, color:Colors.white)),
            Text('${lang['name']} · ${lang['greeting']}', style:AppTheme.body(12, color:Colors.white.withOpacity(0.7))),
          ])),
          if (selected) Container(width:24,height:24, decoration:BoxDecoration(color:Colors.white, shape:BoxShape.circle),
            child:Center(child:Icon(Icons.check_rounded, size:15, color:c))),
        ]),
      ),
    );
  }
}

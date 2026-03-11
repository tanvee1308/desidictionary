import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/content_provider.dart';
import '../../core/services/storage_service.dart';

class MeTab extends StatefulWidget {
  final VoidCallback onLangSwitch;
  const MeTab({super.key, required this.onLangSwitch});
  @override State<MeTab> createState() => _MeTabState();
}

class _MeTabState extends State<MeTab> {
  bool _showApiField = false;
  final _apiCtrl = TextEditingController(text: StorageService.loadApiKey());

  @override void dispose() { _apiCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user!;
    final content = context.watch<ContentProvider>();
    final lv = currentLevel(user.words);
    final nxt = nextLevel(user.words);
    final pct = levelProgress(user.words);
    final totalDone = List.generate(40, (i)=>content.stageDoneCount(i+1)).fold(0, (a,b)=>a+b);
    final langColor = stageColor(_kLangHex[user.langCode] ?? '8C1A38');

    return CustomScrollView(slivers:[
      SliverAppBar(floating:true, backgroundColor:AppTheme.ivory, elevation:0, titleSpacing:22, toolbarHeight:72,
        title:Text('Your Profile', style:AppTheme.display(26, color:AppTheme.textDark))),
      SliverPadding(padding:const EdgeInsets.fromLTRB(22,0,22,100),
        sliver:SliverList(delegate:SliverChildListDelegate([

          // ── Profile card ─────────────────────────────────
          Container(padding:const EdgeInsets.all(20),
            decoration:BoxDecoration(gradient:LinearGradient(colors:[langColor, Color.lerp(langColor,Colors.black,0.28)!], begin:Alignment.topLeft, end:Alignment.bottomRight),
              borderRadius:BorderRadius.circular(24), boxShadow:[BoxShadow(color:langColor.withOpacity(0.4), blurRadius:24, offset:const Offset(0,7))]),
            child:Stack(children:[
              Positioned(right:-18,top:-18,child:Opacity(opacity:0.07, child:DesiIcon(type:DesiIconType.peacock, size:150, color:Colors.white))),
              Row(children:[
                Container(width:58,height:58, decoration:BoxDecoration(color:Colors.white.withOpacity(0.2), shape:BoxShape.circle),
                  child:Center(child:DesiIcon(type:DesiIconType.person, size:30, color:Colors.white))),
                const SizedBox(width:14),
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(user.name, style:AppTheme.display(22, color:Colors.white)),
                  Text(user.langName, style:AppTheme.body(12, color:Colors.white.withOpacity(0.65))),
                  const SizedBox(height:4),
                  Row(children:[
                    DTag(text:'Lv${lv.n}', color:Colors.white, bg:Colors.white.withOpacity(0.2)),
                    const SizedBox(width:6),
                    DTag(text:lv.label, color:Colors.white, bg:Colors.white.withOpacity(0.2)),
                  ]),
                ])),
              ]),
              Positioned(top:0,right:0,child:Column(crossAxisAlignment:CrossAxisAlignment.end,children:[
                Text('STREAK', style:AppTheme.body(8, color:Colors.white.withOpacity(0.5), fw:FontWeight.w700, letterSpacing:1)),
                Row(children:[
                  DesiIcon(type:DesiIconType.flame, size:16, color:const Color(0xFFFFD060)),
                  const SizedBox(width:3),
                  Text('${user.streak}d', style:AppTheme.display(18, color:Colors.white)),
                ]),
              ])),
            ])),
          const SizedBox(height:14),

          // Level progress bar
          Container(padding:const EdgeInsets.all(16),
            decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(18), border:Border.all(color:AppTheme.border)),
            child:Column(children:[
              Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
                Text(lv.label, style:AppTheme.body(12, color:AppTheme.textMid, fw:FontWeight.w700)),
                Text(nxt != null ? '${nxt.wordsNeeded - user.words} more to ${nxt.label}' : 'Max Level!',
                  style:AppTheme.body(11, color:AppTheme.textLight)),
              ]),
              const SizedBox(height:8),
              ClipRRect(borderRadius:BorderRadius.circular(4), child:LinearProgressIndicator(value:pct, minHeight:7, backgroundColor:AppTheme.ivoryD, valueColor:AlwaysStoppedAnimation(langColor))),
            ])),
          const SizedBox(height:14),

          // 2x2 stats
          Row(children:[
            Expanded(child:_StatCard(icon:DesiIconType.book,  label:'Words',   val:'${user.words}', color:AppTheme.red)),
            const SizedBox(width:10),
            Expanded(child:_StatCard(icon:DesiIconType.lotus, label:'Lessons',  val:'$totalDone',    color:AppTheme.teal)),
          ]),
          const SizedBox(height:10),
          Row(children:[
            Expanded(child:_StatCard(icon:DesiIconType.flame,   label:'Streak', val:'${user.streak}d', color:AppTheme.saffron)),
            const SizedBox(width:10),
            Expanded(child:_StatCard(icon:DesiIconType.peacock, label:'Badges', val:'${user.badges.length}', color:AppTheme.magenta)),
          ]),

          const DDivider(color:AppTheme.gold),

          // Badges
          Text('Badges', style:AppTheme.display(20, color:AppTheme.textDark)),
          const SizedBox(height:12),
          GridView.count(crossAxisCount:4, shrinkWrap:true, physics:const NeverScrollableScrollPhysics(),
            mainAxisSpacing:10, crossAxisSpacing:10, childAspectRatio:0.8,
            children:_kBadges.map((b){
              final earned = user.badges.contains(b['id']);
              final bc = b['color'] as Color;
              return AnimatedOpacity(duration:const Duration(milliseconds:300), opacity:earned?1.0:0.3,
                child:Container(padding:const EdgeInsets.symmetric(horizontal:6,vertical:10),
                  decoration:BoxDecoration(color:earned?bc.withOpacity(0.1):AppTheme.white, borderRadius:BorderRadius.circular(14),
                    border:Border.all(color:earned?bc.withOpacity(0.4):AppTheme.border)),
                  child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
                    DesiIcon(type:b['icon'] as DesiIconType, size:26, color:earned?bc:AppTheme.textFaint, fillColor:(earned?bc:AppTheme.textFaint).withOpacity(0.08)),
                    const SizedBox(height:4),
                    Text(b['label'] as String, textAlign:TextAlign.center, style:AppTheme.body(8, color:earned?bc:AppTheme.textFaint, fw:FontWeight.w700), maxLines:2, overflow:TextOverflow.ellipsis),
                  ])));
            }).toList()),

          const DDivider(color:AppTheme.red),

          // Journey progress (all 40)
          Text('Full Journey', style:AppTheme.display(20, color:AppTheme.textDark)),
          const SizedBox(height:4),
          Text('${List.generate(40, (i)=>content.stageDoneCount(i+1)>0?1:0).fold(0,(a,b)=>a+b)} stages started', style:AppTheme.body(12, color:AppTheme.textLight)),
          const SizedBox(height:12),
          ...List.generate(8, (row){
            final start = row * 5;
            return Padding(padding:const EdgeInsets.only(bottom:6),
              child:Row(children:List.generate(5,(col){
                if (start+col >= 40) return const Expanded(child:SizedBox());
                final n = start+col+1;
                final meta = kStageMetadata[n-1];
                final sc = stageColor(meta.$5);
                final prog = content.stageProgressFraction(n);
                return Expanded(child:Padding(padding:const EdgeInsets.symmetric(horizontal:2),
                  child:Tooltip(message:'Stage $n: ${meta.$2}',
                    child:AnimatedContainer(duration:const Duration(milliseconds:300),
                      height:6, decoration:BoxDecoration(
                        color:prog>0?sc:AppTheme.ivoryD,
                        borderRadius:BorderRadius.circular(3),
                      )))));
              })));
          }),

          const DDivider(),

          // Settings
          Text('Settings', style:AppTheme.display(20, color:AppTheme.textDark)),
          const SizedBox(height:12),

          // API key
          _SettingRow(icon:DesiIconType.key, label:'Morni API Key',
            sub:'Claude API key for AI conversations',
            trailing:GestureDetector(onTap:()=>setState(()=>_showApiField=!_showApiField),
              child:DTag(text:_showApiField?'Hide':'Set', color:AppTheme.teal))),
          if (_showApiField) ...[
            const SizedBox(height:8),
            TextField(
              controller:_apiCtrl,
              obscureText:true,
              style:AppTheme.body(13, color:AppTheme.textDark),
              decoration:InputDecoration(
                hintText:'sk-ant-...',
                hintStyle:AppTheme.body(12, color:AppTheme.textFaint),
                filled:true, fillColor:AppTheme.white,
                suffixIcon:GestureDetector(
                  onTap:() async {
                    await StorageService.saveApiKey(_apiCtrl.text.trim());
                    if (mounted) { setState(()=>_showApiField=false); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('API key saved!'))); }
                  },
                  child:Padding(padding:const EdgeInsets.all(10), child:DesiIcon(type:DesiIconType.lotus, size:22, color:AppTheme.teal))),
                border:OutlineInputBorder(borderRadius:BorderRadius.circular(14), borderSide:const BorderSide(color:AppTheme.border)),
                enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(14), borderSide:const BorderSide(color:AppTheme.border)),
                focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(14), borderSide:const BorderSide(color:AppTheme.teal, width:2)),
                contentPadding:const EdgeInsets.symmetric(horizontal:14, vertical:13),
              ),
            ),
          ],
          const SizedBox(height:8),
          _SettingRow(icon:DesiIconType.elephant, label:'Switch Language', sub:'Add or change your learning language',
            trailing:GestureDetector(onTap:widget.onLangSwitch, child:DTag(text:'Change', color:AppTheme.saffron))),
          const SizedBox(height:8),
          GestureDetector(
            onTap:()async { await context.read<UserProvider>().signOut(); },
            child:Container(padding:const EdgeInsets.all(15), decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(14), border:Border.all(color:AppTheme.border)),
              child:Row(children:[DesiIcon(type:DesiIconType.arrow, size:18, color:AppTheme.textLight),
                const SizedBox(width:12), Text('Sign out', style:AppTheme.body(14, color:AppTheme.textLight, fw:FontWeight.w600)),
              ])),
          ),
        ])),
      ),
    ]);
  }
}

class _StatCard extends StatelessWidget {
  final DesiIconType icon; final String label, val; final Color color;
  const _StatCard({required this.icon, required this.label, required this.val, required this.color});
  @override
  Widget build(BuildContext context) => Container(padding:const EdgeInsets.all(15),
    decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(18), border:Border.all(color:AppTheme.border)),
    child:Row(children:[
      DesiIcon(type:icon, size:24, color:color, fillColor:color.withOpacity(0.1)),
      const SizedBox(width:10),
      Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(label, style:AppTheme.body(10, color:AppTheme.textLight, fw:FontWeight.w700, letterSpacing:0.5)),
        Text(val, style:AppTheme.display(20, color:AppTheme.textDark)),
      ])),
    ]));
}

class _SettingRow extends StatelessWidget {
  final DesiIconType icon; final String label, sub; final Widget trailing;
  const _SettingRow({required this.icon,required this.label,required this.sub,required this.trailing});
  @override
  Widget build(BuildContext context) => Container(padding:const EdgeInsets.all(14),
    decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(15), border:Border.all(color:AppTheme.border)),
    child:Row(children:[
      DesiIcon(type:icon, size:20, color:AppTheme.textMid),
      const SizedBox(width:12),
      Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(label, style:AppTheme.body(13, color:AppTheme.textDark, fw:FontWeight.w700)),
        Text(sub, style:AppTheme.body(11, color:AppTheme.textLight)),
      ])),
      trailing,
    ]));
}

const _kLangHex = {'hi':'8C1A38','mr':'5B3FA0','gu':'006858','pa':'1B4080','ur':'7C2D12'};

const _kBadges = [
  {'id':'first_word',  'label':'First Word',   'icon':DesiIconType.lotus,    'color':Color(0xFF006858)},
  {'id':'words_50',    'label':'50 Words',     'icon':DesiIconType.mango,    'color':Color(0xFFA07000)},
  {'id':'words_100',   'label':'100 Words',    'icon':DesiIconType.star8,    'color':Color(0xFFA07000)},
  {'id':'words_250',   'label':'250 Words',    'icon':DesiIconType.flame,    'color':Color(0xFFC96A00)},
  {'id':'first_convo', 'label':'First Convo',  'icon':DesiIconType.elephant, 'color':Color(0xFF8C1A38)},
  {'id':'level_2',     'label':'Level 2',      'icon':DesiIconType.chakra,   'color':Color(0xFF8C1A38)},
  {'id':'station_1',   'label':'Stage 1 Done', 'icon':DesiIconType.lotus,    'color':Color(0xFF006858)},
  {'id':'polyglot',    'label':'Polyglot',     'icon':DesiIconType.peacock,  'color':Color(0xFF5B3FA0)},
];

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/content_provider.dart';
import '../../data/models/content_model.dart';

class HomeTab extends StatelessWidget {
  final VoidCallback goLearn;
  final VoidCallback goMorni;
  final VoidCallback goMe;
  const HomeTab({super.key, required this.goLearn, required this.goMorni, required this.goMe});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user!;
    final content = context.watch<ContentProvider>();
    final lv = currentLevel(user.words);
    final nxtLv = nextLevel(user.words);
    final pct = levelProgress(user.words);
    final lang = _kLangs.firstWhere((l) => l['code']==user.langCode, orElse:()=>_kLangs[0]);
    final langC = stageColor(lang['hex'] as String);
    final next = content.nextLesson;

    return CustomScrollView(slivers:[
      // AppBar
      SliverAppBar(
        floating:true, backgroundColor:AppTheme.ivory, elevation:0,
        titleSpacing:24, toolbarHeight:68,
        title: Row(children:[
          Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
            Text(_greet(), style:AppTheme.body(10, color:AppTheme.textFaint, fw:FontWeight.w700, letterSpacing:1.2)),
            Text(user.name, style:AppTheme.display(26, color:AppTheme.textDark)),
          ])),
          GestureDetector(onTap:goMe,
            child:Container(width:44,height:44, decoration:BoxDecoration(color:AppTheme.white, shape:BoxShape.circle, border:Border.all(color:AppTheme.border, width:1.5), boxShadow:[BoxShadow(color:Colors.black.withOpacity(0.06), blurRadius:10)]),
              child:Center(child:DesiIcon(type:DesiIconType.peacock, size:26, color:AppTheme.red)))),
        ]),
      ),
      SliverPadding(
        padding:const EdgeInsets.fromLTRB(22,0,22,100),
        sliver:SliverList(delegate:SliverChildListDelegate([

          // ── Train Ticket ─────────────────────────────────
          _TrainTicket(user:user, lv:lv, nxtLv:nxtLv, pct:pct, lang:lang, langC:langC, onTap:goLearn),
          const SizedBox(height:18),

          // ── Quick Actions ────────────────────────────────
          Row(children:[
            Expanded(child:_QuickBtn(
              icon:DesiIconType.book, label:'Continue', sub:'Lesson ${next?.lesson ?? 1}',
              gradient:[AppTheme.red, AppTheme.redD], onTap:goLearn)),
            const SizedBox(width:10),
            Expanded(child:_QuickBtn(
              icon:DesiIconType.peacock, label:'Chat with Morni', sub:'AI practice',
              gradient:[AppTheme.textDark, const Color(0xFF3A1005)], onTap:goMorni)),
          ]),
          const SizedBox(height:22),

          // ── Journey preview ───────────────────────────────
          Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
            Text('Your Journey', style:AppTheme.display(20, color:AppTheme.textDark)),
            GestureDetector(onTap:goLearn,
              child:Row(children:[Text('Full map', style:AppTheme.body(12, color:AppTheme.red, fw:FontWeight.w700)),
                const SizedBox(width:4), DesiIcon(type:DesiIconType.arrow, size:14, color:AppTheme.red)])),
          ]),
          const SizedBox(height:12),
          ..._previewStages(context, content),

          const DDivider(color:AppTheme.gold),

          // ── Badges ───────────────────────────────────────
          Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
            Text('Badges', style:AppTheme.display(20, color:AppTheme.textDark)),
            DTag(text:'${user.badges.length} earned', color:AppTheme.gold),
          ]),
          const SizedBox(height:12),
          SizedBox(height:88, child:ListView(
            scrollDirection:Axis.horizontal,
            children:_kBadges.map((b) {
              final earned = user.badges.contains(b['id']);
              final bc = b['color'] as Color;
              return AnimatedOpacity(
                duration:const Duration(milliseconds:300), opacity:earned?1.0:0.3,
                child:Container(
                  width:74, margin:const EdgeInsets.only(right:10),
                  padding:const EdgeInsets.symmetric(horizontal:6, vertical:10),
                  decoration:BoxDecoration(
                    color:earned?bc.withOpacity(0.1):AppTheme.white,
                    borderRadius:BorderRadius.circular(16),
                    border:Border.all(color:earned?bc.withOpacity(0.35):AppTheme.border, width:1.5),
                  ),
                  child:Column(mainAxisAlignment:MainAxisAlignment.center, children:[
                    DesiIcon(type:b['icon'] as DesiIconType, size:28, color:earned?bc:AppTheme.textFaint, fillColor:(earned?bc:AppTheme.textFaint).withOpacity(0.1)),
                    const SizedBox(height:5),
                    Text(b['label'] as String, textAlign:TextAlign.center,
                      style:AppTheme.body(8, color:earned?bc:AppTheme.textFaint, fw:FontWeight.w700), maxLines:2, overflow:TextOverflow.ellipsis),
                  ]),
                ),
              );
            }).toList(),
          )),

          const DDivider(color:AppTheme.red),

          // ── Books promo ───────────────────────────────────
          Container(
            padding:const EdgeInsets.all(20),
            decoration:BoxDecoration(
              gradient:const LinearGradient(colors:[Color(0xFF1C0800), Color(0xFF3A1005)]),
              borderRadius:BorderRadius.circular(22),
            ),
            child:Row(children:[
              Opacity(opacity:0.6, child:DesiIcon(type:DesiIconType.book, size:40, color:AppTheme.saffron, fillColor:AppTheme.saffron.withOpacity(0.2))),
              const SizedBox(width:16),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                Text('OUR BOOKS', style:AppTheme.body(9, color:AppTheme.saffron, fw:FontWeight.w700, letterSpacing:1.2)),
                const SizedBox(height:3),
                Text('Activity books & phrasebooks', style:AppTheme.display(15, color:Colors.white)),
                Text('thedesidictionary.com', style:AppTheme.body(10, color:Colors.white.withOpacity(0.32))),
              ])),
              Container(padding:const EdgeInsets.symmetric(horizontal:14,vertical:10),
                decoration:BoxDecoration(color:AppTheme.saffron, borderRadius:BorderRadius.circular(12)),
                child:Text('Shop', style:AppTheme.body(12, color:const Color(0xFF1C0800), fw:FontWeight.w700))),
            ]),
          ),
        ])),
      ),
    ]);
  }

  List<Widget> _previewStages(BuildContext ctx, ContentProvider c) {
    return List.generate(3, (i) {
      final n = kStageMetadata[i];
      final sc = stageColor(n.$5);
      final prog = c.stageProgressFraction(n.$1);
      final isCur = n.$1 == 1;
      final iconType = _iconFromName(n.$4);
      return GestureDetector(
        onTap: goLearn,
        child: Container(
          margin:const EdgeInsets.only(bottom:9),
          padding:const EdgeInsets.all(13),
          decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(18), border:Border.all(color:AppTheme.border)),
          child:Row(children:[
            ProgressRing(value:prog, color:sc, size:44,
              child:DesiIcon(type:iconType, size:20, color:sc)),
            const SizedBox(width:12),
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
              Text(n.$2, style:AppTheme.display(15, color:AppTheme.textDark)),
              Text('${n.$3} · ${(prog*100).round()}% done', style:AppTheme.body(11, color:AppTheme.textLight)),
            ])),
            if (isCur) DTag(text:'Active', color:sc)
            else DesiIcon(type:DesiIconType.arrow, size:14, color:AppTheme.textFaint),
          ]),
        ),
      );
    });
  }

  String _greet() {
    final h = DateTime.now().hour;
    if (h<12) return 'GOOD MORNING';
    if (h<17) return 'GOOD AFTERNOON';
    return 'GOOD EVENING';
  }
}

// ── Train Ticket ──────────────────────────────────────────────
class _TrainTicket extends StatelessWidget {
  final UserState user;
  final Level lv, nxtLv;
  final double pct;
  final Map<String,dynamic> lang;
  final Color langC;
  final VoidCallback onTap;
  const _TrainTicket({required this.user,required this.lv,required this.nxtLv,required this.pct,required this.lang,required this.langC,required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(borderRadius:BorderRadius.circular(22), boxShadow:[BoxShadow(color:Colors.black.withOpacity(0.14), blurRadius:30, offset:const Offset(0,8))]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Column(children:[
          // Colour top
          Container(
            padding:const EdgeInsets.all(20),
            decoration:BoxDecoration(gradient:LinearGradient(colors:[langC, Color.lerp(langC,Colors.black,0.3)!], begin:Alignment.topLeft, end:Alignment.bottomRight)),
            child:Stack(children:[
              Positioned(right:-18,top:-18, child:Opacity(opacity:0.08,
                child:DesiIcon(type:DesiIconType.peacock, size:130, color:Colors.white, fillColor:Colors.transparent))),
              Row(crossAxisAlignment:CrossAxisAlignment.start, children:[
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                  Text('LEARNING', style:AppTheme.body(9, color:Colors.white.withOpacity(0.5), fw:FontWeight.w700, letterSpacing:1.4)),
                  const SizedBox(height:5),
                  Text(lang['native'] as String, style:AppTheme.display(30, color:Colors.white)),
                  Text(lang['name'] as String, style:AppTheme.body(13, color:Colors.white.withOpacity(0.65))),
                ])),
                Column(crossAxisAlignment:CrossAxisAlignment.end, children:[
                  Text('LEVEL', style:AppTheme.body(9, color:Colors.white.withOpacity(0.5), fw:FontWeight.w700, letterSpacing:1.4)),
                  Text('${lv.n}', style:AppTheme.display(26, color:Colors.white)),
                  Text(lv.label, style:AppTheme.body(10, color:Colors.white.withOpacity(0.6))),
                ]),
              ]),
            ]),
          ),
          // Perforation
          Container(color:AppTheme.ivoryM, height:14, child:Row(children:[
            Container(width:12,height:12,decoration:const BoxDecoration(color:AppTheme.ivory,shape:BoxShape.circle),margin:const EdgeInsets.only(left:-6)),
            Expanded(child:SizedBox(height:2, child:CustomPaint(painter:_DashPainter()))),
            Container(width:12,height:12,decoration:const BoxDecoration(color:AppTheme.ivory,shape:BoxShape.circle),margin:const EdgeInsets.only(right:-6)),
          ])),
          // Bottom
          Container(color:AppTheme.ivoryM, padding:const EdgeInsets.fromLTRB(20,12,20,16), child:Column(children:[
            Row(children:[
              _stat('Words', '${user.words}'),
              const SizedBox(width:20),
              _stat('Stage', '${context.read<ContentProvider>().nextLesson?.stage ?? 1}/40'),
              const Spacer(),
              Column(crossAxisAlignment:CrossAxisAlignment.end, children:[
                Text('NEXT LEVEL', style:AppTheme.body(9, color:AppTheme.textFaint, fw:FontWeight.w700, letterSpacing:1.2)),
                Text(nextLevel(user.words) != null ? '${nxtLv.wordsNeeded - user.words} to go' : 'Master!',
                  style:AppTheme.body(12, color:AppTheme.textMid, fw:FontWeight.w700)),
              ]),
            ]),
            const SizedBox(height:10),
            ClipRRect(borderRadius:BorderRadius.circular(3), child:LinearProgressIndicator(value:pct, minHeight:5, backgroundColor:AppTheme.ivoryD, valueColor:AlwaysStoppedAnimation(langC))),
            const SizedBox(height:5),
            Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
              Text(lv.label, style:AppTheme.body(10, color:AppTheme.textFaint)),
              if (nextLevel(user.words) != null) Text('${nxtLv.label} →', style:AppTheme.body(10, color:AppTheme.textFaint)),
            ]),
          ])),
        ]),
      ),
    ),
  );

  Widget _stat(String label, String val) => Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
    Text(label.toUpperCase(), style:AppTheme.body(9, color:AppTheme.textFaint, fw:FontWeight.w700, letterSpacing:1.2)),
    Text(val, style:AppTheme.display(20, color:AppTheme.textDark)),
  ]);
}

class _DashPainter extends CustomPainter {
  @override void paint(Canvas c, Size s) {
    final p = Paint()..color=AppTheme.ivoryD..strokeWidth=1.5..style=PaintingStyle.stroke;
    final PathEffect = 5.0;
    for (double x=0; x<s.width; x+=8) {
      c.drawLine(Offset(x,s.height/2), Offset(x+4,s.height/2), p);
    }
  }
  @override bool shouldRepaint(_) => false;
}

class _QuickBtn extends StatelessWidget {
  final DesiIconType icon;
  final String label, sub;
  final List<Color> gradient;
  final VoidCallback onTap;
  const _QuickBtn({required this.icon,required this.label,required this.sub,required this.gradient,required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child:Container(
      padding:const EdgeInsets.all(16),
      decoration:BoxDecoration(
        gradient:LinearGradient(colors:gradient, begin:Alignment.topLeft, end:Alignment.bottomRight),
        borderRadius:BorderRadius.circular(18),
        boxShadow:[BoxShadow(color:gradient[0].withOpacity(0.35), blurRadius:18, offset:const Offset(0,5))],
      ),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
        DesiIcon(type:icon, size:28, color:Colors.white, fillColor:Colors.white.withOpacity(0.15)),
        const SizedBox(height:10),
        Text(label, style:AppTheme.display(15, color:Colors.white)),
        Text(sub, style:AppTheme.body(10, color:Colors.white.withOpacity(0.6))),
      ]),
    ),
  );
}

const _kLangs = [
  {'code':'hi','name':'Hindi',   'native':'हिन्दी', 'hex':'8C1A38'},
  {'code':'mr','name':'Marathi', 'native':'मराठी',  'hex':'5B3FA0'},
  {'code':'gu','name':'Gujarati','native':'ગુજરાતી','hex':'006858'},
  {'code':'pa','name':'Punjabi', 'native':'ਪੰਜਾਬੀ', 'hex':'1B4080'},
  {'code':'ur','name':'Urdu',    'native':'اردو',   'hex':'7C2D12'},
];

const _kBadges = [
  {'id':'first_word', 'label':'First Word',  'icon':DesiIconType.lotus,    'color':Color(0xFF006858)},
  {'id':'words_50',   'label':'50 Words',    'icon':DesiIconType.mango,    'color':Color(0xFFA07000)},
  {'id':'words_100',  'label':'100 Words',   'icon':DesiIconType.star8,    'color':Color(0xFFA07000)},
  {'id':'words_250',  'label':'250 Words',   'icon':DesiIconType.flame,    'color':Color(0xFFC96A00)},
  {'id':'first_convo','label':'First Convo', 'icon':DesiIconType.elephant, 'color':Color(0xFF8C1A38)},
  {'id':'level_2',    'label':'Level 2',     'icon':DesiIconType.chakra,   'color':Color(0xFF8C1A38)},
  {'id':'station_1',  'label':'Stage 1',     'icon':DesiIconType.lotus,    'color':Color(0xFF006858)},
  {'id':'polyglot',   'label':'Polyglot',    'icon':DesiIconType.peacock,  'color':Color(0xFF5B3FA0)},
];

DesiIconType _iconFromName(String name) => switch (name) {
  'wave'     => DesiIconType.wave,
  'peacock'  => DesiIconType.peacock,
  'star8'    => DesiIconType.star8,
  'lotus'    => DesiIconType.lotus,
  'elephant' => DesiIconType.elephant,
  'mango'    => DesiIconType.mango,
  'leaf'     => DesiIconType.leaf,
  'sun'      => DesiIconType.sun,
  'home'     => DesiIconType.home,
  'arrow'    => DesiIconType.arrow,
  'key'      => DesiIconType.key,
  'mountain' => DesiIconType.mountain,
  'book'     => DesiIconType.book,
  'person'   => DesiIconType.person,
  'flame'    => DesiIconType.flame,
  'diya'     => DesiIconType.diya,
  'chat'     => DesiIconType.chat,
  'moon'     => DesiIconType.moon,
  'chakra'   => DesiIconType.chakra,
  'deer'     => DesiIconType.deer,
  'fish'     => DesiIconType.fish,
  'tree'     => DesiIconType.tree,
  'temple'   => DesiIconType.temple,
  'trophy'   => DesiIconType.trophy,
  _          => DesiIconType.star8,
};

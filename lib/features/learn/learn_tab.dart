import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/content_provider.dart';
import '../../core/services/audio_service.dart';
import '../../data/models/content_model.dart';

// ── Helper ────────────────────────────────────────────────────
DesiIconType _icon(String name) => switch(name){
  'wave'=>DesiIconType.wave,'peacock'=>DesiIconType.peacock,'star8'=>DesiIconType.star8,
  'lotus'=>DesiIconType.lotus,'elephant'=>DesiIconType.elephant,'mango'=>DesiIconType.mango,
  'leaf'=>DesiIconType.leaf,'sun'=>DesiIconType.sun,'home'=>DesiIconType.home,
  'arrow'=>DesiIconType.arrow,'key'=>DesiIconType.key,'mountain'=>DesiIconType.mountain,
  'book'=>DesiIconType.book,'person'=>DesiIconType.person,'flame'=>DesiIconType.flame,
  'diya'=>DesiIconType.diya,'chat'=>DesiIconType.chat,'moon'=>DesiIconType.moon,
  'chakra'=>DesiIconType.chakra,'deer'=>DesiIconType.deer,'fish'=>DesiIconType.fish,
  'tree'=>DesiIconType.tree,'temple'=>DesiIconType.temple,'trophy'=>DesiIconType.trophy,
  _=>DesiIconType.star8,
};

// ── Learn Tab root ────────────────────────────────────────────
class LearnTab extends StatefulWidget {
  const LearnTab({super.key});
  @override State<LearnTab> createState() => _LearnTabState();
}

class _LearnTabState extends State<LearnTab> {
  bool _showScript = true;
  _ActiveSession? _session;
  _SelStage? _selStage;

  @override
  Widget build(BuildContext context) {
    if (_session != null) return LessonPlayer(
      session: _session!,
      showScript: _showScript,
      onDone: () => setState(() => _session = null),
    );
    if (_selStage != null) return _LessonList(
      sel: _selStage!,
      showScript: _showScript,
      onBack: () => setState(() => _selStage = null),
      onStart: (sess) => setState(() { _selStage = null; _session = sess; }),
    );
    return _StageMap(
      showScript: _showScript,
      onToggleScript: () => setState(() => _showScript = !_showScript),
      onSelectStage: (s) => setState(() => _selStage = s),
    );
  }
}

// ── Stage Map (40 stages) ─────────────────────────────────────
class _SelStage { final Stage stage; final Color color; _SelStage(this.stage, this.color); }
class _ActiveSession {
  final Stage stage; final Lesson lesson; final Color color;
  final String langCode;
  _ActiveSession({required this.stage, required this.lesson, required this.color, required this.langCode});
}

class _StageMap extends StatefulWidget {
  final bool showScript;
  final VoidCallback onToggleScript;
  final ValueChanged<_SelStage> onSelectStage;
  const _StageMap({required this.showScript, required this.onToggleScript, required this.onSelectStage});
  @override State<_StageMap> createState() => _StageMapState();
}

class _StageMapState extends State<_StageMap> {
  int? _expanded;

  @override
  Widget build(BuildContext context) {
    final content = context.watch<ContentProvider>();
    return Stack(children:[
      CustomScrollView(slivers:[
        SliverAppBar(
          floating:true, backgroundColor:AppTheme.ivory, elevation:0,
          titleSpacing:22, toolbarHeight:72,
          title:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
            Text('Your Journey', style:AppTheme.display(26, color:AppTheme.textDark)),
            Text('40 stages · ${content.langCode == 'hi' ? 'Hindi' : content.langCode.toUpperCase()} · All unlocked', style:AppTheme.body(12, color:AppTheme.textLight)),
          ]),
        ),
        SliverPadding(
          padding:const EdgeInsets.fromLTRB(22,4,22,100),
          sliver:SliverList(delegate:SliverChildBuilderDelegate(
            (_, idx) {
              final meta = kStageMetadata[idx];
              final sc = stageColor(meta.$5);
              final iconT = _icon(meta.$4);
              final prog = content.stageProgressFraction(meta.$1);
              final isOpen = _expanded == meta.$1;
              return _StageRow(
                meta:meta, sc:sc, iconT:iconT, prog:prog, isOpen:isOpen,
                onToggle:() => setState(()=>_expanded=isOpen?null:meta.$1),
                onSelect:(stage) => widget.onSelectStage(_SelStage(stage, sc)),
                content:content,
              );
            },
            childCount:kStageMetadata.length,
          )),
        ),
      ]),
      // Script toggle pill
      Positioned(top:16, right:18, child:SafeArea(
        child:GestureDetector(
          onTap:widget.onToggleScript,
          child:AnimatedContainer(
            duration:const Duration(milliseconds:200),
            padding:const EdgeInsets.symmetric(horizontal:14, vertical:7),
            decoration:BoxDecoration(
              color:widget.showScript?AppTheme.red:AppTheme.white,
              borderRadius:BorderRadius.circular(22),
              border:Border.all(color:widget.showScript?AppTheme.red:AppTheme.border, width:1.5),
            ),
            child:Row(mainAxisSize:MainAxisSize.min, children:[
              DesiIcon(type:DesiIconType.book, size:14, color:widget.showScript?AppTheme.white:AppTheme.textMid),
              const SizedBox(width:5),
              Text(widget.showScript?'Script: on':'Script: off', style:AppTheme.body(11, color:widget.showScript?AppTheme.white:AppTheme.textMid, fw:FontWeight.w700)),
            ]),
          ),
        ),
      )),
    ]);
  }
}

class _StageRow extends StatelessWidget {
  final (int,String,String,String,String) meta;
  final Color sc; final DesiIconType iconT;
  final double prog; final bool isOpen;
  final VoidCallback onToggle;
  final ValueChanged<Stage> onSelect;
  final ContentProvider content;
  const _StageRow({required this.meta,required this.sc,required this.iconT,required this.prog,required this.isOpen,required this.onToggle,required this.onSelect,required this.content});

  @override
  Widget build(BuildContext context) {
    final stage = content.getStage(meta.$1);
    final done = content.stageDoneCount(meta.$1);
    final total = stage?.lessons.length ?? 20;
    return Padding(
      padding:const EdgeInsets.only(bottom:8),
      child:Column(children:[
        // Row
        GestureDetector(onTap:onToggle, child:Row(children:[
          // Circle
          AnimatedContainer(duration:const Duration(milliseconds:220), width:38,height:38,
            decoration:BoxDecoration(
              color:isOpen?sc:(prog>0?sc.withOpacity(0.18):AppTheme.white), shape:BoxShape.circle,
              border:Border.all(color:sc, width:prog>0||isOpen?3:2),
              boxShadow:isOpen?[BoxShadow(color:sc.withOpacity(0.45),blurRadius:14,offset:const Offset(0,4))]:[],
            ),
            child:Center(child:DesiIcon(type:iconT, size:18, color:isOpen?AppTheme.white:(prog>0?sc:sc.withOpacity(0.5))))),
          const SizedBox(width:12),
          // Card
          Expanded(child:AnimatedContainer(duration:const Duration(milliseconds:220),
            padding:const EdgeInsets.symmetric(horizontal:14, vertical:11),
            decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(16), border:Border.all(color:isOpen?sc.withOpacity(0.42):AppTheme.border)),
            child:Row(children:[
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                Text(meta.$2, style:AppTheme.display(15, color:AppTheme.textDark)),
                Row(children:[
                  CefrTag(cefr:meta.$3),
                  const SizedBox(width:6),
                  Text('$done/$total lessons', style:AppTheme.body(10, color:AppTheme.textLight)),
                ]),
              ])),
              if (prog>0) ...[SizedBox(width:36,child:ClipRRect(borderRadius:BorderRadius.circular(2),
                child:LinearProgressIndicator(value:prog,minHeight:4,backgroundColor:AppTheme.ivoryD,valueColor:AlwaysStoppedAnimation(sc)))),
                const SizedBox(width:8)],
              AnimatedRotation(duration:const Duration(milliseconds:200), turns:isOpen?0.5:0.0,
                child:DesiIcon(type:DesiIconType.arrow, size:14, color:AppTheme.textFaint)),
            ]),
          )),
        ])),
        // Lesson list (collapsed)
        if (isOpen && stage != null) Padding(
          padding:const EdgeInsets.only(left:50, top:8),
          child:Column(children:[
            Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
              Text('LESSONS', style:AppTheme.body(9, color:AppTheme.textFaint, fw:FontWeight.w700, letterSpacing:1.2)),
              GestureDetector(
                onTap:()=>onSelect(stage),
                child:DTag(text:'See all 20 →', color:sc),
              ),
            ]),
            const SizedBox(height:8),
            // Show first 4
            ...stage.lessons.take(4).map((l) {
              final isDone = content.isLessonDone(meta.$1, l.number);
              return GestureDetector(
                onTap:()=>onSelect(stage),
                child:Container(
                  margin:const EdgeInsets.only(bottom:6),
                  padding:const EdgeInsets.symmetric(horizontal:13,vertical:11),
                  decoration:BoxDecoration(
                    color:isDone?sc.withOpacity(0.06):AppTheme.white,
                    borderRadius:BorderRadius.circular(12),
                    border:Border.all(color:isDone?sc.withOpacity(0.3):AppTheme.border),
                  ),
                  child:Row(children:[
                    DesiIcon(type:isDone?DesiIconType.lotus:DesiIconType.arrow, size:14, color:isDone?sc:AppTheme.textFaint),
                    const SizedBox(width:10),
                    Expanded(child:Text('${l.number}. ${l.title}', style:AppTheme.body(12, color:isDone?sc:AppTheme.textDark, fw:FontWeight.w600))),
                    if (isDone) DTag(text:'Done', color:sc, fontSize:9),
                  ]),
                ),
              );
            }),
          ]),
        ),
      ]),
    );
  }
}

// ── Lesson List ───────────────────────────────────────────────
class _LessonList extends StatelessWidget {
  final _SelStage sel;
  final bool showScript;
  final VoidCallback onBack;
  final ValueChanged<_ActiveSession> onStart;
  const _LessonList({required this.sel,required this.showScript,required this.onBack,required this.onStart});

  @override
  Widget build(BuildContext context) {
    final content = context.watch<ContentProvider>();
    final sc = sel.color;
    return CustomScrollView(slivers:[
      SliverAppBar(
        floating:true, backgroundColor:AppTheme.ivory, elevation:0,
        leading:GestureDetector(onTap:onBack,
          child:Container(margin:const EdgeInsets.all(8),decoration:BoxDecoration(color:AppTheme.white,borderRadius:BorderRadius.circular(12),border:Border.all(color:AppTheme.border)),
            child:Center(child:DesiIcon(type:DesiIconType.arrow, size:18, color:AppTheme.textMid)))),
        title:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
          DTag(text:'${sel.stage.cefr} · Stage ${sel.stage.number}', color:sc),
          Text(sel.stage.title, style:AppTheme.display(20, color:AppTheme.textDark)),
        ]),
      ),
      SliverPadding(
        padding:const EdgeInsets.fromLTRB(22,4,22,100),
        sliver:SliverList(delegate:SliverChildBuilderDelegate(
          (_, i) {
            final lesson = sel.stage.lessons[i];
            final isDone = content.isLessonDone(sel.stage.number, lesson.number);
            return GestureDetector(
              onTap:()=>onStart(_ActiveSession(stage:sel.stage, lesson:lesson, color:sc, langCode:content.langCode)),
              child:Container(
                margin:const EdgeInsets.only(bottom:10),
                padding:const EdgeInsets.all(15),
                decoration:BoxDecoration(
                  color:AppTheme.white,
                  borderRadius:BorderRadius.circular(18),
                  border:Border.all(color:isDone?sc.withOpacity(0.35):AppTheme.border, width:isDone?1.5:1.5),
                ),
                child:Row(children:[
                  ProgressRing(value:isDone?1.0:0.0, color:sc, size:46,
                    child:DesiIcon(type:_icon(sel.stage.icon), size:20, color:sc)),
                  const SizedBox(width:14),
                  Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                    Text('${lesson.number}. ${lesson.title}', style:AppTheme.display(15, color:AppTheme.textDark)),
                    Text('${lesson.phrases.length} phrases', style:AppTheme.body(11, color:AppTheme.textLight)),
                    const SizedBox(height:6),
                    // first 3 phrase tags
                    Wrap(spacing:5, runSpacing:3, children:[
                      ...lesson.phrases.take(3).map((p)=>DTag(text:p.r.length>14?'${p.r.substring(0,12)}…':p.r, color:sc, fontSize:10)),
                    ]),
                  ])),
                  DesiIcon(type:isDone?DesiIconType.lotus:DesiIconType.arrow, size:18, color:isDone?sc:AppTheme.textFaint),
                ]),
              ),
            );
          },
          childCount:sel.stage.lessons.length,
        )),
      ),
    ]);
  }
}

// ── Lesson Player ─────────────────────────────────────────────
class LessonPlayer extends StatefulWidget {
  final _ActiveSession session;
  final bool showScript;
  final VoidCallback onDone;
  const LessonPlayer({super.key, required this.session, required this.showScript, required this.onDone});
  @override State<LessonPlayer> createState() => _LessonPlayerState();
}

class _LessonPlayerState extends State<LessonPlayer> {
  int _idx = 0;
  bool _complete = false;
  bool _speaking = false;
  bool _recording = false;

  Phrase get p => widget.session.lesson.phrases[_idx];
  bool get atEnd => _idx >= widget.session.lesson.phrases.length - 1;
  Color get sc => widget.session.color;
  double get pct => (_idx+1) / widget.session.lesson.phrases.length;
  String get langCode => widget.session.langCode;

  Future<void> _speak() async {
    setState(()=>_speaking=true);
    // Use native script for better pronunciation
    await AudioService.speakNative(p.n, langCode);
    if (mounted) setState(()=>_speaking=false);
  }

  void _next() {
    if (atEnd) _finish();
    else setState(()=>_idx++);
  }

  Future<void> _finish() async {
    await context.read<ContentProvider>().markDone(widget.session.stage.number, widget.session.lesson.number);
    await context.read<UserProvider>().addWords(widget.session.lesson.phrases.length);
    setState(()=>_complete=true);
  }

  @override
  Widget build(BuildContext context) {
    if (_complete) return _DoneScreen(session:widget.session, onDone:widget.onDone);
    final typeInfo = switch(p.type) {
      PType.culture => (DesiIconType.lotus, AppTheme.magenta, AppTheme.magentaP, 'Cultural'),
      PType.nuance  => (DesiIconType.diya,  AppTheme.saffron, AppTheme.saffronP, 'Nuance'),
      PType.pron    => (DesiIconType.wave,  const Color(0xFF1B4080), const Color(0xFFDCEAFC), 'Pronunciation'),
      _             => null,
    };

    return Column(children:[
      // Header
      SafeArea(bottom:false, child:Padding(padding:const EdgeInsets.fromLTRB(20,12,20,0),
        child:Row(children:[
          _BackBtn(onTap:widget.onDone),
          const SizedBox(width:12),
          Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
            Text(widget.session.lesson.title, style:AppTheme.body(13, color:AppTheme.textDark, fw:FontWeight.w700)),
            Text('${_idx+1} / ${widget.session.lesson.phrases.length}', style:AppTheme.body(10, color:AppTheme.textLight)),
          ])),
          Text('${(pct*100).round()}%', style:AppTheme.display(14, color:AppTheme.textLight)),
        ]),
      )),
      _ProgressBar(value:pct, color:sc),

      // Card
      Expanded(child:SingleChildScrollView(
        padding:const EdgeInsets.fromLTRB(20,4,20,12),
        child:AnimatedSwitcher(duration:const Duration(milliseconds:260),
          child:Container(
            key:ValueKey(_idx),
            decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(24), border:Border.all(color:AppTheme.border),
              boxShadow:[BoxShadow(color:Colors.black.withOpacity(0.07), blurRadius:22, offset:const Offset(0,5))]),
            child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
              // Colour band
              Container(height:5, decoration:BoxDecoration(gradient:LinearGradient(colors:[sc,sc.withOpacity(0.7)]), borderRadius:const BorderRadius.vertical(top:Radius.circular(24)))),
              Padding(padding:const EdgeInsets.all(22), child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                // Type tag
                if (typeInfo != null) ...[
                  Row(children:[
                    DesiIcon(type:typeInfo.$1, size:14, color:typeInfo.$2),
                    const SizedBox(width:6),
                    DTag(text:typeInfo.$4, color:typeInfo.$2, bg:typeInfo.$3),
                  ]),
                  const SizedBox(height:12),
                ],
                // Romanisation
                RichLabel(text:p.r, baseStyle:AppTheme.body(p.r.length>22?22:28, color:AppTheme.red, fw:FontWeight.w700).copyWith(fontStyle:FontStyle.italic)),
                const SizedBox(height:8),
                // Script
                AnimatedDefaultTextStyle(duration:const Duration(milliseconds:300),
                  style:TextStyle(fontSize:p.n.length>10?26:38, fontWeight:FontWeight.w600,
                    color:widget.showScript?AppTheme.textDark:AppTheme.textDark.withOpacity(0.18), height:1.25),
                  child:Text(p.n, textDirection: langCode=='ur'?TextDirection.rtl:TextDirection.ltr)),
                const SizedBox(height:10),
                // English meaning
                RichLabel(text:p.e, baseStyle:AppTheme.display(20, color:AppTheme.textDark)),
                // Nuance
                if (p.nuance != null) ...[const SizedBox(height:14),
                  Container(padding:const EdgeInsets.fromLTRB(13,11,11,11),
                    decoration:BoxDecoration(border:Border(left:BorderSide(color:sc, width:3))),
                    child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                      Row(children:[DesiIcon(type:DesiIconType.diya, size:12, color:sc), const SizedBox(width:5),
                        Text('NOTE', style:AppTheme.body(9, color:sc, fw:FontWeight.w700, letterSpacing:1.2))]),
                      const SizedBox(height:4),
                      RichLabel(text:p.nuance!, baseStyle:AppTheme.body(13, color:AppTheme.textMid, height:1.75)),
                    ])),
                ],
                // Context
                if (p.ctx != null) ...[const SizedBox(height:10),
                  Container(padding:const EdgeInsets.all(12), decoration:BoxDecoration(color:AppTheme.ivoryD, borderRadius:BorderRadius.circular(12)),
                    child:RichLabel(text:p.ctx!, baseStyle:AppTheme.body(12, color:AppTheme.textLight, height:1.65).copyWith(fontStyle:FontStyle.italic))),
                ],
                const SizedBox(height:16),
                // Audio buttons
                Row(children:[
                  Expanded(child:_AudioBtn(speaking:_speaking, onTap:_speak)),
                  const SizedBox(width:10),
                  Expanded(child:_RecordBtn(recording:_recording, onTap:()=>setState(()=>_recording=!_recording))),
                ]),
              ])),
            ]),
          ),
        ),
      )),
      // Nav
      _LessonNav(idx:_idx, atEnd:atEnd, sc:sc, onBack:()=>setState(()=>_idx--), onNext:_next),
    ]);
  }
}

class _BackBtn extends StatelessWidget {
  final VoidCallback onTap;
  const _BackBtn({required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap:onTap,
    child:Container(width:36,height:36, decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(12), border:Border.all(color:AppTheme.border)),
      child:Center(child:DesiIcon(type:DesiIconType.arrow, size:16, color:AppTheme.textDark))));
}

class _ProgressBar extends StatelessWidget {
  final double value; final Color color;
  const _ProgressBar({required this.value, required this.color});
  @override
  Widget build(BuildContext context) => Padding(padding:const EdgeInsets.fromLTRB(20,8,20,4),
    child:ClipRRect(borderRadius:BorderRadius.circular(2),
      child:LinearProgressIndicator(value:value, minHeight:3, backgroundColor:AppTheme.ivoryD, valueColor:AlwaysStoppedAnimation(color))));
}

class _LessonNav extends StatelessWidget {
  final int idx; final bool atEnd; final Color sc;
  final VoidCallback onBack, onNext;
  const _LessonNav({required this.idx,required this.atEnd,required this.sc,required this.onBack,required this.onNext});
  @override
  Widget build(BuildContext context) => Padding(padding:const EdgeInsets.fromLTRB(20,0,20,24),
    child:Row(children:[
      GestureDetector(onTap:idx>0?onBack:null,
        child:AnimatedContainer(duration:const Duration(milliseconds:180),width:50,height:50,
          decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(14), border:Border.all(color:AppTheme.border, width:1.5)),
          child:Center(child:DesiIcon(type:DesiIconType.arrow, size:18, color:idx>0?AppTheme.textDark:AppTheme.textFaint)))),
      const SizedBox(width:10),
      Expanded(child:GestureDetector(onTap:onNext,
        child:Container(height:50,
          decoration:BoxDecoration(
            gradient:LinearGradient(colors:atEnd?[AppTheme.teal,const Color(0xFF004D44)]:[sc,sc.withOpacity(0.85)]),
            borderRadius:BorderRadius.circular(14),
            boxShadow:[BoxShadow(color:sc.withOpacity(0.4), blurRadius:18, offset:const Offset(0,5))],
          ),
          child:Center(child:Text(atEnd?'Complete lesson':'Next', style:AppTheme.body(14, color:AppTheme.white, fw:FontWeight.w700)))))),
    ]));
}

class _AudioBtn extends StatelessWidget {
  final bool speaking; final VoidCallback onTap;
  const _AudioBtn({required this.speaking, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap:onTap,
    child:AnimatedContainer(duration:const Duration(milliseconds:200),
      padding:const EdgeInsets.symmetric(vertical:13),
      decoration:BoxDecoration(
        color:speaking?AppTheme.teal.withOpacity(0.18):AppTheme.ivoryD,
        borderRadius:BorderRadius.circular(14),
        border:Border.all(color:speaking?AppTheme.teal:AppTheme.border, width:1.5)),
      child:Row(mainAxisAlignment:MainAxisAlignment.center, children:[
        DesiIcon(type:DesiIconType.wave, size:16, color:speaking?AppTheme.teal:AppTheme.textMid),
        const SizedBox(width:7),
        Text(speaking?'Playing…':'Listen', style:AppTheme.body(12, color:speaking?AppTheme.teal:AppTheme.textDark, fw:FontWeight.w700)),
      ])));
}

class _RecordBtn extends StatelessWidget {
  final bool recording; final VoidCallback onTap;
  const _RecordBtn({required this.recording, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap:onTap,
    child:AnimatedContainer(duration:const Duration(milliseconds:200),
      padding:const EdgeInsets.symmetric(vertical:13),
      decoration:BoxDecoration(
        color:AppTheme.red.withOpacity(recording?0.14:0.07),
        borderRadius:BorderRadius.circular(14),
        border:Border.all(color:AppTheme.red.withOpacity(recording?1.0:0.28), width:1.5)),
      child:Row(mainAxisAlignment:MainAxisAlignment.center, children:[
        DesiIcon(type:DesiIconType.flame, size:16, color:AppTheme.red),
        const SizedBox(width:7),
        Text(recording?'Recording…':'Say it', style:AppTheme.body(12, color:AppTheme.red, fw:FontWeight.w700)),
      ])));
}

class _DoneScreen extends StatelessWidget {
  final _ActiveSession session; final VoidCallback onDone;
  const _DoneScreen({required this.session, required this.onDone});
  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor:AppTheme.ivory,
    body:Center(child:Padding(padding:const EdgeInsets.all(32),
      child:Column(mainAxisAlignment:MainAxisAlignment.center, children:[
        DesiIcon(type:DesiIconType.lotus, size:72, color:AppTheme.teal, fillColor:AppTheme.teal.withOpacity(0.12)),
        const SizedBox(height:22),
        Text('Lesson complete!', style:AppTheme.display(28, color:AppTheme.textDark)),
        const SizedBox(height:8),
        Text('+${session.lesson.phrases.length} words added', style:AppTheme.body(14, color:AppTheme.textLight)),
        const SizedBox(height:30),
        PBtn(text:'Back to lessons', onTap:onDone, full:false),
      ]))));
}

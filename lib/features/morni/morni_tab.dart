import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';
import '../../core/services/gemini_service.dart';

const _kScenarios = [
  {'id':'free',     'title':'Free Chat',          'sub':'Talk about anything',           'icon':DesiIconType.peacock, 'color':'8C1A38', 'prompt':'The user wants to have a free flowing conversation. Be warm and curious.'},
  {'id':'chai',     'title':'Chai Time',           'sub':'Food, chai, family talk',       'icon':DesiIconType.diya,   'color':'C96A00', 'prompt':'You\'re sharing chai and snacks. Talk about chai, food, home cooking, family gatherings.'},
  {'id':'bazaar',   'title':'At the Bazaar',       'sub':'Shopping & bargaining',         'icon':DesiIconType.mango,  'color':'006858', 'prompt':'You\'re at a bustling bazaar. Help the user practice bargaining, asking prices, directions.'},
  {'id':'family',   'title':'Family Gathering',    'sub':'Festivals, relatives',          'icon':DesiIconType.lotus,  'color':'5B3FA0', 'prompt':'It\'s a family gathering — wedding, festival, Eid, Diwali. Practice family words, celebrations.'},
  {'id':'dhaba',    'title':'At the Dhaba',        'sub':'Ordering food & drinks',        'icon':DesiIconType.flame,  'color':'A07000', 'prompt':'You\'re at a roadside dhaba. Practice ordering food, describing dishes, asking about specials.'},
  {'id':'rishta',   'title':'Rishta Talk',         'sub':'Formal family introductions',   'icon':DesiIconType.star8,  'color':'7C2D12', 'prompt':'A formal rishta (family introductions for potential marriage). Formal register, respectful language.'},
];

class MorniTab extends StatefulWidget {
  const MorniTab({super.key});
  @override State<MorniTab> createState() => _MorniTabState();
}

class _MorniTabState extends State<MorniTab> {
  String? _scnId;
  @override
  Widget build(BuildContext context) {
    if (_scnId != null) {
      final scn = _kScenarios.firstWhere((s) => s['id'] == _scnId);
      return _ChatView(scenario:scn, onBack:()=>setState(()=>_scnId=null));
    }
    return _ScenarioPicker(onSelect:(id)=>setState(()=>_scnId=id));
  }
}

class _ScenarioPicker extends StatelessWidget {
  final ValueChanged<String> onSelect;
  const _ScenarioPicker({required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user!;
    final sc = _kScenarios[0]; // free chat as feature
    return CustomScrollView(slivers:[
      SliverAppBar(
        floating:true, backgroundColor:AppTheme.ivory, elevation:0,
        titleSpacing:22, toolbarHeight:72,
        title:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
          Text('Morni', style:AppTheme.display(26, color:AppTheme.textDark)),
          Text('AI speaking partner · ${user.langName}', style:AppTheme.body(12, color:AppTheme.textLight)),
        ]),
      ),
      SliverPadding(padding:const EdgeInsets.fromLTRB(22,0,22,100),
        sliver:SliverList(delegate:SliverChildListDelegate([
          // Featured
          GestureDetector(onTap:()=>onSelect('free'),
            child:Container(
              padding:const EdgeInsets.all(20),
              decoration:BoxDecoration(
                gradient:const LinearGradient(colors:[AppTheme.red, AppTheme.redD], begin:Alignment.topLeft, end:Alignment.bottomRight),
                borderRadius:BorderRadius.circular(24),
                boxShadow:[BoxShadow(color:AppTheme.red.withOpacity(0.4), blurRadius:28, offset:const Offset(0,8))],
              ),
              child:Stack(children:[
                Positioned(right:-16,top:-16,child:Opacity(opacity:0.12, child:DesiIcon(type:DesiIconType.peacock, size:130, color:Colors.white))),
                Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                  Row(children:[
                    DesiIcon(type:DesiIconType.peacock, size:40, color:Colors.white, fillColor:Colors.white.withOpacity(0.15)),
                    const SizedBox(width:12),
                    Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                      Text('Morni', style:AppTheme.display(22, color:Colors.white)),
                      Text('Your AI language partner', style:AppTheme.body(12, color:Colors.white.withOpacity(0.65))),
                    ]),
                  ]),
                  const SizedBox(height:16),
                  Container(padding:const EdgeInsets.all(14), decoration:BoxDecoration(color:Colors.white.withOpacity(0.15), borderRadius:BorderRadius.circular(16)),
                    child:Text('Aree yaar, kem cho? 🦚 Let\'s practise ${user.langName} together — what do you want to talk about today?', style:AppTheme.body(13, color:Colors.white, height:1.65))),
                  const SizedBox(height:14),
                  Container(padding:const EdgeInsets.symmetric(horizontal:18,vertical:12),
                    decoration:BoxDecoration(color:Colors.white, borderRadius:BorderRadius.circular(14)),
                    child:Row(mainAxisSize:MainAxisSize.min, children:[
                      Text('Start free chat', style:AppTheme.body(13, color:AppTheme.red, fw:FontWeight.w700)),
                      const SizedBox(width:6),
                      DesiIcon(type:DesiIconType.arrow, size:14, color:AppTheme.red),
                    ])),
                ]),
              ]),
            ),
          ),
          const SizedBox(height:18),
          Text('CHOOSE A SCENARIO', style:AppTheme.body(10, color:AppTheme.textFaint, fw:FontWeight.w700, letterSpacing:1.5)),
          const SizedBox(height:10),
          GridView.count(crossAxisCount:2, shrinkWrap:true, physics:const NeverScrollableScrollPhysics(),
            mainAxisSpacing:10, crossAxisSpacing:10, childAspectRatio:1.18,
            children:_kScenarios.skip(1).map((s){
              final c = stageColor(s['color'] as String);
              return GestureDetector(onTap:()=>onSelect(s['id'] as String),
                child:Container(
                  padding:const EdgeInsets.all(14),
                  decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(20), border:Border.all(color:AppTheme.border)),
                  child:Stack(children:[
                    Positioned(right:-8,top:-8,child:Opacity(opacity:0.06,child:DesiIcon(type:s['icon'] as DesiIconType, size:70, color:c))),
                    Column(crossAxisAlignment:CrossAxisAlignment.start, mainAxisAlignment:MainAxisAlignment.end, children:[
                      DesiIcon(type:s['icon'] as DesiIconType, size:28, color:c, fillColor:c.withOpacity(0.12)),
                      const SizedBox(height:8),
                      Text(s['title'] as String, style:AppTheme.display(14, color:AppTheme.textDark)),
                      const SizedBox(height:2),
                      Text(s['sub'] as String, style:AppTheme.body(10, color:AppTheme.textLight), maxLines:2, overflow:TextOverflow.ellipsis),
                    ]),
                  ]),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height:16),
          Container(padding:const EdgeInsets.all(14), decoration:BoxDecoration(color:AppTheme.saffronP, borderRadius:BorderRadius.circular(16), border:Border.all(color:AppTheme.saffron.withOpacity(0.3))),
          child:Row(children:[
            DesiIcon(type:DesiIconType.diya, size:18, color:AppTheme.saffron),
            const SizedBox(width:10),
            Expanded(child:Text('Morni is powered by Gemini 2.0 Flash. Replies may not always be perfect — don\'t share sensitive personal or financial information.', style:AppTheme.body(11, color:AppTheme.saffron, height:1.6))),
          ])),
        ])),
      ),
    ]);
  }
}

class _ChatView extends StatefulWidget {
  final Map<String,dynamic> scenario;
  final VoidCallback onBack;
  const _ChatView({required this.scenario, required this.onBack});
  @override State<_ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<_ChatView> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  final List<({String role, String text})> _msgs = [];
  bool _typing = false;

  @override void dispose() { _ctrl.dispose(); _scroll.dispose(); super.dispose(); }

  String get _langCode => context.read<UserProvider>().user?.langCode ?? 'hi';

  Future<void> _send(String text) async {
    if (text.trim().isEmpty || _typing) return;
    setState(() {
      _msgs.add((role:'user', text:text.trim()));
      _typing = true;
    });
    _ctrl.clear();
    _scrollDown();

    final hist = _msgs.map((m) => {
      'role': m.role == 'user' ? 'User' : 'Morni',
      'content': m.text,
    }).toList();
    final reply = await GeminiService.morniChat(
      userMessage: '[${widget.scenario['title']}] ${text.trim()}',
      selectedLanguage: _langCode,
      history: hist,
    );

    if (mounted) {
      setState(() { _msgs.add((role:'assistant', text:reply)); _typing = false; });
      _scrollDown();
    }
  }

  void _scrollDown() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration:const Duration(milliseconds:300), curve:Curves.easeOut);
  });

  @override
  Widget build(BuildContext context) {
    final c = stageColor(widget.scenario['color'] as String);
    return Column(children:[
      // Header
      Container(decoration:BoxDecoration(color:c, boxShadow:[BoxShadow(color:c.withOpacity(0.4), blurRadius:12, offset:const Offset(0,3))]),
        child:SafeArea(bottom:false, child:Padding(padding:const EdgeInsets.fromLTRB(16,10,16,14),
          child:Row(children:[
            GestureDetector(onTap:widget.onBack,
              child:Container(width:38,height:38,decoration:BoxDecoration(color:Colors.white.withOpacity(0.18),borderRadius:BorderRadius.circular(12)),
                child:Center(child:DesiIcon(type:DesiIconType.arrow, size:18, color:Colors.white)))),
            const SizedBox(width:12),
            DesiIcon(type:widget.scenario['icon'] as DesiIconType, size:34, color:Colors.white, fillColor:Colors.white.withOpacity(0.12)),
            const SizedBox(width:10),
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
              Text('Morni', style:AppTheme.display(18, color:Colors.white)),
              Text(widget.scenario['title'] as String, style:AppTheme.body(12, color:Colors.white.withOpacity(0.7))),
            ])),
          ]),
        )),
      ),
      // Messages
      Expanded(child:ListView.builder(
        controller:_scroll,
        padding:const EdgeInsets.fromLTRB(16,12,16,12),
        itemCount:_msgs.length + (_typing?1:0),
        itemBuilder:(_, i) {
          if (i == _msgs.length) return _TypingBubble();
          final m = _msgs[i];
          final isUser = m.role == 'user';
          return Align(alignment:isUser?Alignment.centerRight:Alignment.centerLeft,
            child:Container(
              constraints:BoxConstraints(maxWidth:MediaQuery.of(context).size.width*0.78),
              margin:const EdgeInsets.only(bottom:10),
              padding:const EdgeInsets.symmetric(horizontal:15, vertical:11),
              decoration:BoxDecoration(
                color:isUser?c:AppTheme.white,
                borderRadius:BorderRadius.only(
                  topLeft:const Radius.circular(18), topRight:const Radius.circular(18),
                  bottomLeft:isUser?const Radius.circular(18):Radius.zero,
                  bottomRight:isUser?Radius.zero:const Radius.circular(18),
                ),
                boxShadow:[BoxShadow(color:Colors.black.withOpacity(0.07), blurRadius:10, offset:const Offset(0,3))],
              ),
              child:Text(m.text, style:AppTheme.body(14, color:isUser?Colors.white:AppTheme.textDark, height:1.6)),
            ),
          );
        },
      )),
      // Input
      Container(padding:EdgeInsets.fromLTRB(14, 10, 14, MediaQuery.of(context).viewInsets.bottom + 14),
        decoration:BoxDecoration(color:AppTheme.white, border:Border(top:BorderSide(color:AppTheme.border))),
        child:Row(children:[
          Expanded(child:TextField(
            controller:_ctrl,
            onSubmitted:_send,
            style:AppTheme.body(14, color:AppTheme.textDark),
            decoration:InputDecoration(
              hintText:'Say something in ${context.read<UserProvider>().user?.langName ?? 'Hindi'}…',
              hintStyle:AppTheme.body(14, color:AppTheme.textFaint),
              filled:true, fillColor:AppTheme.ivory,
              border:OutlineInputBorder(borderRadius:BorderRadius.circular(22), borderSide:const BorderSide(color:AppTheme.border)),
              enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(22), borderSide:const BorderSide(color:AppTheme.border)),
              focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(22), borderSide:BorderSide(color:c, width:1.5)),
              contentPadding:const EdgeInsets.symmetric(horizontal:16, vertical:11),
            ),
          )),
          const SizedBox(width:8),
          GestureDetector(onTap:()=>_send(_ctrl.text),
            child:Container(width:44,height:44, decoration:BoxDecoration(color:c, shape:BoxShape.circle, boxShadow:[BoxShadow(color:c.withOpacity(0.4), blurRadius:12, offset:const Offset(0,3))]),
              child:Center(child:DesiIcon(type:DesiIconType.arrow, size:20, color:Colors.white)))),
        ]),
      ),
    ]);
  }
}

class _TypingBubble extends StatefulWidget { @override _TypingBubbleState createState()=>_TypingBubbleState(); }
class _TypingBubbleState extends State<_TypingBubble> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  @override void initState() { super.initState(); _ctrl=AnimationController(vsync:this,duration:const Duration(milliseconds:900))..repeat(); }
  @override void dispose() { _ctrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Align(alignment:Alignment.centerLeft,
    child:AnimatedBuilder(animation:_ctrl, builder:(_,__) => Container(
      margin:const EdgeInsets.only(bottom:10),
      padding:const EdgeInsets.symmetric(horizontal:18, vertical:14),
      decoration:BoxDecoration(color:AppTheme.white, borderRadius:const BorderRadius.only(topLeft:Radius.circular(18),topRight:Radius.circular(18),bottomRight:Radius.circular(18))),
      child:Row(mainAxisSize:MainAxisSize.min, children:List.generate(3,(i){
        final delay = i/3.0;
        final phase = ((_ctrl.value - delay) % 1.0).abs();
        final size = 4.0 + (phase<0.5?phase:1.0-phase)*5.0;
        return Container(margin:const EdgeInsets.symmetric(horizontal:2), width:size, height:size, decoration:BoxDecoration(color:AppTheme.red, shape:BoxShape.circle));
      })),
    )));
}

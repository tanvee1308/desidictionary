import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';

class SocialTab extends StatelessWidget {
  const SocialTab({super.key});
  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user!;
    return CustomScrollView(slivers:[
      SliverAppBar(floating:true, backgroundColor:AppTheme.ivory, elevation:0, titleSpacing:22, toolbarHeight:72,
        title:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text('Community', style:AppTheme.display(26, color:AppTheme.textDark)),
          Text('Learn together', style:AppTheme.body(12, color:AppTheme.textLight)),
        ])),
      SliverPadding(padding:const EdgeInsets.fromLTRB(22,0,22,100),
        sliver:SliverList(delegate:SliverChildListDelegate([
          // Rank card
          Container(padding:const EdgeInsets.all(18),
            decoration:BoxDecoration(gradient:const LinearGradient(colors:[AppTheme.red, AppTheme.redD]), borderRadius:BorderRadius.circular(22),
              boxShadow:[BoxShadow(color:AppTheme.red.withOpacity(0.4), blurRadius:24, offset:const Offset(0,7))]),
            child:Row(children:[
              DesiIcon(type:DesiIconType.trophy, size:42, color:const Color(0xFFFFD060), fillColor:Colors.white.withOpacity(0.1)),
              const SizedBox(width:14),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text('YOUR RANK', style:AppTheme.body(9, color:Colors.white.withOpacity(0.5), fw:FontWeight.w700, letterSpacing:1.2)),
                Text('#${_stubRank(user.words)}', style:AppTheme.display(28, color:Colors.white)),
                Text('${user.words} words · ${user.streak} day streak', style:AppTheme.body(11, color:Colors.white.withOpacity(0.65))),
              ])),
              DTag(text:currentLevel(user.words).label, color:Colors.white, bg:Colors.white.withOpacity(0.18)),
            ])),
          const SizedBox(height:18),

          // Weekly challenges
          Text('WEEKLY CHALLENGES', style:AppTheme.body(10, color:AppTheme.textFaint, fw:FontWeight.w700, letterSpacing:1.5)),
          const SizedBox(height:10),
          ..._kChallenges.map((ch){
            final c = stageColor(ch['color'] as String);
            return Container(margin:const EdgeInsets.only(bottom:10), padding:const EdgeInsets.all(14),
              decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(18), border:Border.all(color:AppTheme.border)),
              child:Row(children:[
                Container(width:44,height:44, decoration:BoxDecoration(color:c.withOpacity(0.1), borderRadius:BorderRadius.circular(13)),
                  child:Center(child:DesiIcon(type:ch['icon'] as DesiIconType, size:22, color:c))),
                const SizedBox(width:12),
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(ch['title'] as String, style:AppTheme.display(14, color:AppTheme.textDark)),
                  Text(ch['sub'] as String, style:AppTheme.body(11, color:AppTheme.textLight)),
                ])),
                DTag(text:'+${ch['pts']} pts', color:c),
              ]));
          }),
          const SizedBox(height:18),

          // Leaderboard
          Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
            Text('Leaderboard', style:AppTheme.display(20, color:AppTheme.textDark)),
            DTag(text:'This week', color:AppTheme.teal),
          ]),
          const SizedBox(height:10),
          ..._kLeaderboard.asMap().entries.map((e){
            final idx = e.key; final entry = e.value;
            final isTop = idx < 3;
            final topColors = [const Color(0xFFFFC107), const Color(0xFF9E9E9E), const Color(0xFFBF8D50)];
            return Container(margin:const EdgeInsets.only(bottom:8), padding:const EdgeInsets.symmetric(horizontal:14, vertical:12),
              decoration:BoxDecoration(color:AppTheme.white, borderRadius:BorderRadius.circular(15), border:Border.all(color:AppTheme.border)),
              child:Row(children:[
                SizedBox(width:32, child: isTop
                  ? DesiIcon(type:DesiIconType.star8, size:22, color:topColors[idx], fillColor:topColors[idx].withOpacity(0.15))
                  : Text('${idx+1}', textAlign:TextAlign.center, style:AppTheme.body(14, color:AppTheme.textLight, fw:FontWeight.w700))),
                const SizedBox(width:10),
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
                  Text(entry['name'] as String, style:AppTheme.display(13, color:AppTheme.textDark)),
                  Text(entry['lang'] as String, style:AppTheme.body(10, color:AppTheme.textLight)),
                ])),
                Text('${entry['pts']} pts', style:AppTheme.body(13, color:AppTheme.textMid, fw:FontWeight.w700)),
              ]));
          }),
          const SizedBox(height:18),
          // Invite
          Container(padding:const EdgeInsets.all(18),
            decoration:BoxDecoration(color:AppTheme.goldP, borderRadius:BorderRadius.circular(20), border:Border.all(color:AppTheme.gold.withOpacity(0.3))),
            child:Column(children:[
              DesiIcon(type:DesiIconType.elephant, size:36, color:AppTheme.gold, fillColor:AppTheme.gold.withOpacity(0.12)),
              const SizedBox(height:10),
              Text('Bring your family along', style:AppTheme.display(17, color:AppTheme.textDark)),
              const SizedBox(height:4),
              Text('Learning a heritage language is better together. Share Desi Dictionary with your cousins, parents, and grandparents.',
                textAlign:TextAlign.center, style:AppTheme.body(12, color:AppTheme.textLight, height:1.7)),
              const SizedBox(height:14),
              PBtn(text:'Invite Family', color:AppTheme.gold, trailing:DesiIcon(type:DesiIconType.arrow, size:18, color:AppTheme.white)),
            ])),
        ])),
      ),
    ]);
  }

  int _stubRank(int words) => words == 0 ? 847 : (1000 ~/ (words + 1)).clamp(1, 999);
}

const _kChallenges = [
  {'title':'5-day Streak',  'sub':'Practice every day this week',  'color':'8C1A38', 'pts':50,  'icon':DesiIconType.flame},
  {'title':'50 New Words',  'sub':'Expand your vocabulary',        'color':'006858', 'pts':100, 'icon':DesiIconType.lotus},
  {'title':'Morni Session', 'sub':'Have 3 chats with Morni',       'color':'5B3FA0', 'pts':75,  'icon':DesiIconType.peacock},
];

const _kLeaderboard = [
  {'name':'Priya Mehta',      'lang':'Hindi',   'pts':1240},
  {'name':'Gurpreet Singh',   'lang':'Punjabi',  'pts':1185},
  {'name':'Ananya Patel',     'lang':'Gujarati', 'pts':1072},
  {'name':'Rohan Sharma',     'lang':'Hindi',   'pts':985},
  {'name':'Fatima Malik',     'lang':'Urdu',     'pts':920},
  {'name':'Kavitha Desai',    'lang':'Marathi',  'pts':876},
  {'name':'Aditya Kumar',     'lang':'Hindi',   'pts':810},
];

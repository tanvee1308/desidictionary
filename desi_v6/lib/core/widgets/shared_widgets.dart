import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'desi_icons.dart';

export 'desi_icons.dart';

// ── Tag pill ─────────────────────────────────────────────────
class DTag extends StatelessWidget {
  final String text;
  final Color color;
  final Color? bg;
  final double fontSize;
  const DTag({super.key, required this.text, this.color=AppTheme.red, this.bg, this.fontSize=11});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal:10, vertical:3),
    decoration: BoxDecoration(color: bg ?? color.withOpacity(0.13), borderRadius:BorderRadius.circular(8)),
    child: Text(text, style:AppTheme.body(fontSize, color:color, fw:FontWeight.w700)),
  );
}

// ── CEFR badge ────────────────────────────────────────────────
class CefrTag extends StatelessWidget {
  final String cefr;
  const CefrTag({super.key, required this.cefr});
  static const Map<String, Color> _colors = {
    'A1': Color(0xFF006858), 'A2': Color(0xFF1B4080),
    'B1': Color(0xFFA01448), 'B2': Color(0xFF5B3FA0),
    'C1': Color(0xFFC96A00), 'C2': Color(0xFF8C1A38),
  };
  @override
  Widget build(BuildContext context) {
    final c = _colors[cefr] ?? AppTheme.red;
    return DTag(text: cefr, color: c);
  }
}

// ── Diamond divider ───────────────────────────────────────────
class DDivider extends StatelessWidget {
  final Color color;
  const DDivider({super.key, this.color=AppTheme.red});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical:14),
    child: CustomPaint(size:const Size(double.infinity, 10), painter:_DiamondPainter(color)),
  );
}
class _DiamondPainter extends CustomPainter {
  final Color c;
  _DiamondPainter(this.c);
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawLine(Offset(0,5), Offset(size.width,5), Paint()..color=c.withOpacity(0.2)..strokeWidth=0.5);
    final n = (size.width/10).floor();
    for (int i=0; i<n; i++) {
      final cx = i*10.0+5;
      final p = Path()..moveTo(cx,1.5)..lineTo(cx+3,5)..lineTo(cx,8.5)..lineTo(cx-3,5)..close();
      canvas.drawPath(p, Paint()..color=c.withOpacity(i%4==0?0.36:0.0)..style=PaintingStyle.fill);
      canvas.drawPath(p, Paint()..color=c.withOpacity(i%4==0?0.36:0.14)..style=PaintingStyle.stroke..strokeWidth=0.5);
    }
  }
  @override bool shouldRepaint(_) => false;
}

// ── Primary button ────────────────────────────────────────────
class PBtn extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final Color color;
  final bool full;
  final Widget? trailing;
  const PBtn({super.key, required this.text, this.onTap, this.color=AppTheme.red, this.full=true, this.trailing});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: full ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal:28, vertical:16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors:[color, _darken(color, 0.1)], begin:Alignment.topLeft, end:Alignment.bottomRight),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color:color.withOpacity(0.36), blurRadius:22, offset:const Offset(0,7))],
      ),
      child: Row(mainAxisAlignment:MainAxisAlignment.center, mainAxisSize:full?MainAxisSize.max:MainAxisSize.min, children:[
        Text(text, style:AppTheme.body(15, color:AppTheme.white, fw:FontWeight.w700)),
        if (trailing != null) ...[const SizedBox(width:8), trailing!],
      ]),
    ),
  );
  Color _darken(Color c, double amt) => Color.fromARGB(c.alpha, (c.red*(1-amt)).round(), (c.green*(1-amt)).round(), (c.blue*(1-amt)).round());
}

// ── Ghost button ──────────────────────────────────────────────
class GBtn extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final Color color;
  const GBtn({super.key, required this.text, this.onTap, this.color=AppTheme.red});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity, padding: const EdgeInsets.symmetric(horizontal:28, vertical:15),
      decoration: BoxDecoration(borderRadius:BorderRadius.circular(18), border:Border.all(color:color, width:1.5)),
      child: Center(child: Text(text, style:AppTheme.body(15, color:color, fw:FontWeight.w700))),
    ),
  );
}

// ── Rich text (bold/italic) ────────────────────────────────────
class RichLabel extends StatelessWidget {
  final String text;
  final TextStyle baseStyle;
  const RichLabel({super.key, required this.text, required this.baseStyle});
  @override
  Widget build(BuildContext context) {
    final spans = <InlineSpan>[];
    var rem = text;
    while (rem.isNotEmpty) {
      final bi=rem.indexOf('*'), ii=rem.indexOf('_');
      int next = -1;
      if (bi>=0&&ii>=0) next=bi<ii?bi:ii; else if(bi>=0) next=bi; else if(ii>=0) next=ii;
      if (next<0) { spans.add(TextSpan(text:rem,style:baseStyle)); break; }
      if (next>0) spans.add(TextSpan(text:rem.substring(0,next),style:baseStyle));
      final ch=rem[next];
      final end=rem.indexOf(ch,next+1);
      if (end<0) { spans.add(TextSpan(text:rem.substring(next),style:baseStyle)); break; }
      spans.add(TextSpan(text:rem.substring(next+1,end), style:baseStyle.copyWith(
        fontWeight: ch=='*'?FontWeight.w700:baseStyle.fontWeight,
        fontStyle:  ch=='_'?FontStyle.italic:baseStyle.fontStyle,
      )));
      rem=rem.substring(end+1);
    }
    return Text.rich(TextSpan(children:spans));
  }
}

// ── Stage colour helper ────────────────────────────────────────
Color stageColor(String hex) => Color(int.parse('FF$hex', radix: 16));

// ── Dot background ─────────────────────────────────────────────
class DotBg extends StatelessWidget {
  final Color color;
  final Widget child;
  const DotBg({super.key, required this.color, required this.child});
  @override
  Widget build(BuildContext context) => CustomPaint(painter: _DotPainter(color), child: child);
}
class _DotPainter extends CustomPainter {
  final Color c;
  _DotPainter(this.c);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = c.withOpacity(0.09);
    const s = 18.0;
    for (double x=0; x<size.width+s; x+=s) for(double y=0; y<size.height+s; y+=s) {
      canvas.drawCircle(Offset(x,y), 1.4, p);
      canvas.drawCircle(Offset(x+s/2,y+s/2), 1.4, p);
    }
  }
  @override bool shouldRepaint(_) => false;
}

// ── Progress ring ──────────────────────────────────────────────
class ProgressRing extends StatelessWidget {
  final double value; // 0..1
  final Color color;
  final double size;
  final Widget? child;
  const ProgressRing({super.key, required this.value, required this.color, this.size=48, this.child});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: size, height: size,
    child: CustomPaint(painter: _RingPainter(value, color), child: child != null ? Center(child:child) : null),
  );
}
class _RingPainter extends CustomPainter {
  final double value;
  final Color color;
  _RingPainter(this.value, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(center: size.center(Offset.zero), radius: size.width/2 - 3);
    canvas.drawArc(rect, -math.pi/2, math.pi*2, false, Paint()..color=color.withOpacity(0.15)..strokeWidth=3..style=PaintingStyle.stroke..strokeCap=StrokeCap.round);
    if (value > 0) canvas.drawArc(rect, -math.pi/2, math.pi*2*value, false, Paint()..color=color..strokeWidth=3..style=PaintingStyle.stroke..strokeCap=StrokeCap.round);
  }
  @override bool shouldRepaint(_) => true;
}

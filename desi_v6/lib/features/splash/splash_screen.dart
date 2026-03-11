import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';

const _kLangs = [
  {'code':'hi','greeting':'Namaste',      'native':'नमस्ते',       'color':0xFF8C1A38},
  {'code':'gu','greeting':'Kem cho',      'native':'કેમ છો',       'color':0xFF006858},
  {'code':'pa','greeting':'Sat Sri Akal', 'native':'ਸਤ ਸ੍ਰੀ ਅਕਾਲ', 'color':0xFF1B4080},
  {'code':'mr','greeting':'Namaskar',     'native':'नमस्कार',      'color':0xFF5B3FA0},
  {'code':'ur','greeting':'Adaab',        'native':'آداب',          'color':0xFF7C2D12},
];

class SplashScreen extends StatefulWidget {
  final VoidCallback onDone;
  const SplashScreen({super.key, required this.onDone});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  int _idx = 0;
  late AnimationController _fadeCtrl;
  late AnimationController _scaleCtrl;
  late Animation<double> _fade;
  late Animation<double> _scale;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _fadeCtrl  = AnimationController(vsync:this, duration:const Duration(milliseconds:380));
    _scaleCtrl = AnimationController(vsync:this, duration:const Duration(milliseconds:550));
    _fade  = CurvedAnimation(parent:_fadeCtrl,  curve:Curves.easeIn);
    _scale = Tween<double>(begin:0.82,end:1.0).animate(CurvedAnimation(parent:_scaleCtrl, curve:Curves.elasticOut));
    _fadeCtrl.forward(); _scaleCtrl.forward();
    _schedule();
  }

  void _schedule() {
    _timer = Timer(const Duration(milliseconds:900), () {
      if (!mounted) return;
      if (_idx < _kLangs.length - 1) {
        _fadeCtrl.reverse().then((_) {
          if (mounted) setState(() => _idx++);
          _fadeCtrl.forward();
          _scaleCtrl.reset(); _scaleCtrl.forward();
        });
        _schedule();
      } else {
        Future.delayed(const Duration(milliseconds:600), widget.onDone);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _fadeCtrl.dispose();
    _scaleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = _kLangs[_idx];
    final c = Color(lang['color'] as int);

    return GestureDetector(
      onTap: widget.onDone,
      child: AnimatedContainer(
        duration: const Duration(milliseconds:420),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [c, Color.lerp(c, const Color(0xFF1C0800), 0.38)!],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
        ),
        child: Stack(children: [
          // Dot background
          Positioned.fill(child: DotBg(color: Colors.white, child: const SizedBox.expand())),

          // Jaipuri border frame
          Positioned.fill(child: _BorderFrame(color: Colors.white.withOpacity(0.08))),

          // Peacock watermark (large, faded, top right)
          Positioned(top:-18, right:-18,
            child: Opacity(opacity:0.06,
              child: DesiIcon(type:DesiIconType.peacock, size:200, color:Colors.white, fillColor:Colors.white.withOpacity(0.1)))),

          // Lotus watermark (bottom left)
          Positioned(bottom:-20, left:-20,
            child: Opacity(opacity:0.05,
              child: DesiIcon(type:DesiIconType.lotus, size:160, color:Colors.white))),

          // Centre greeting
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(mainAxisSize:MainAxisSize.min, children: [
                  // Native script (big Shrikhand)
                  Text(lang['native'] as String,
                    style: AppTheme.display(62, color:Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height:10),
                  // Romanisation
                  Text((lang['greeting'] as String).toUpperCase(),
                    style: AppTheme.body(13, color:Colors.white.withOpacity(0.5), fw:FontWeight.w700),
                    letterSpacing: 3.5,
                  ),
                  const SizedBox(height:22),
                  // Horizontal diamond divider
                  SizedBox(width:120, child: DDivider(color:Colors.white.withOpacity(0.5))),
                ]),
              ),
            ),
          ),

          // Bottom wordmark
          Positioned(
            bottom: 72, left: 0, right: 0,
            child: Column(children:[
              // Peacock icon (the brand one, small)
              DesiIcon(type:DesiIconType.peacock, size:36, color:Colors.white.withOpacity(0.85), fillColor:Colors.white.withOpacity(0.08)),
              const SizedBox(height:10),
              Text('the desi dictionary', style:AppTheme.display(16, color:Colors.white.withOpacity(0.75))),
            ]),
          ),

          // Language dots
          Positioned(
            bottom: 36, left: 0, right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_kLangs.length, (i) => AnimatedContainer(
                duration: const Duration(milliseconds:300),
                margin: const EdgeInsets.symmetric(horizontal:4),
                height: 3, width: i==_idx ? 22 : 4,
                decoration: BoxDecoration(
                  color: i==_idx ? Colors.white : Colors.white.withOpacity(0.28),
                  borderRadius: BorderRadius.circular(2),
                ),
              )),
            ),
          ),
        ]),
      ),
    );
  }
}

// Jaipuri woodblock-style border frame
class _BorderFrame extends StatelessWidget {
  final Color color;
  const _BorderFrame({required this.color});
  @override
  Widget build(BuildContext context) => CustomPaint(painter: _FramePainter(color));
}
class _FramePainter extends CustomPainter {
  final Color c;
  _FramePainter(this.c);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color=c..strokeWidth=1.5..style=PaintingStyle.stroke;
    const m = 20.0, cx = 18.0;
    // Outer rect
    canvas.drawRect(Rect.fromLTRB(m,m,size.width-m,size.height-m), p);
    // Corner motifs
    for (final corner in [
      [m,m,1.0,1.0],[size.width-m,m,-1.0,1.0],
      [m,size.height-m,1.0,-1.0],[size.width-m,size.height-m,-1.0,-1.0]
    ]) {
      final x=corner[0],y=corner[1],dx=corner[2],dy=corner[3];
      canvas.drawLine(Offset(x,y), Offset(x+dx*cx,y), p);
      canvas.drawLine(Offset(x,y), Offset(x,y+dy*cx), p);
      // Small diamond
      final dp = Path()..moveTo(x+dx*8,y)..lineTo(x+dx*14,y+dy*6)..lineTo(x+dx*8,y+dy*12)..lineTo(x+dx*2,y+dy*6)..close();
      canvas.drawPath(dp, Paint()..color=c..style=PaintingStyle.fill);
    }
  }
  @override bool shouldRepaint(_) => false;
}

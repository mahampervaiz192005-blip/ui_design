

// flutter me koi appp bnate hue koi packageimpe hotaa use flutter k package me se lte hain






//=============================================
//                          LAB TASK
//===================
//                            STATE_FULL WIDGET
//==============================================
import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const WelcomeScreen(),
    );
  }
}

// ─────────────────────────── COLOURS ───────────────────────────
class C {
  static const bg       = Color(0xFF0A0014);
  static const bg2      = Color(0xFF12002E);
  static const purple   = Color(0xFFBF5AF2);
  static const teal     = Color(0xFF30D5C8);
  static const pink     = Color(0xFFFF6B9D);
  static const gold     = Color(0xFFFFD700);
  static const glass    = Color(0x1AFFFFFF);
  static const border   = Color(0x33FFFFFF);
  static const textSub  = Color(0xAAFFFFFF);
}

// ─────────────────────────── ANIMATED ORB ───────────────────────────
class _Orb extends StatefulWidget {
  final Color color;
  final double size, top, left;
  final int seconds;
  const _Orb({required this.color, required this.size,
    required this.top, required this.left, required this.seconds});
  @override State<_Orb> createState() => _OrbState();
}
class _OrbState extends State<_Orb> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
  AnimationController(vsync: this, duration: Duration(seconds: widget.seconds))
    ..repeat(reverse: true);
  late final Animation<double> _f =
  Tween<double>(begin: -16, end: 16)
      .animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
  @override void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _f,
    builder: (_, __) => Positioned(
      top: widget.top + _f.value, left: widget.left,
      child: IgnorePointer(
        child: Container(
          width: widget.size, height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [
              widget.color.withOpacity(0.5),
              widget.color.withOpacity(0.0),
            ]),
          ),
        ),
      ),
    ),
  );
}

// ─────────────────────────── SPINNING RING ───────────────────────────
class _Ring extends StatefulWidget {
  final double size; final Color color; final int seconds;
  const _Ring({required this.size, required this.color, required this.seconds});
  @override State<_Ring> createState() => _RingState();
}
class _RingState extends State<_Ring> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
  AnimationController(vsync: this, duration: Duration(seconds: widget.seconds))
    ..repeat();
  @override void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (_, child) => Transform.rotate(angle: _c.value * 2 * math.pi, child: child),
    child: SizedBox(
      width: widget.size, height: widget.size,
      child: CustomPaint(painter: _DashPainter(widget.color)),
    ),
  );
}
class _DashPainter extends CustomPainter {
  final Color color;
  _DashPainter(this.color);
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color.withOpacity(0.7)
      ..strokeWidth = 2 ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final c = Offset(s.width / 2, s.height / 2);
    final r = s.width / 2 - 2;
    const n = 14;
    const da = (2 * math.pi) / (n * 2);
    for (int i = 0; i < n; i++) {
      canvas.drawArc(Rect.fromCircle(center: c, radius: r), i * 2 * da, da, false, p);
    }
  }
  @override bool shouldRepaint(_) => false;
}

// ─────────────────────────── GRID PAINTER ───────────────────────────
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white..strokeWidth = 0.5;
    for (double x = 0; x < size.width;  x += 40) canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    for (double y = 0; y < size.height; y += 40) canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
  }
  @override bool shouldRepaint(_) => false;
}

// ─────────────────────────── GLASS CARD (Stateful Widget 1) ───────────────────────────
class _GlassCard extends StatefulWidget {
  final IconData icon; final String title, subtitle;
  final Color accent; final VoidCallback onTap;
  const _GlassCard({required this.icon, required this.title,
    required this.subtitle, required this.accent, required this.onTap});
  @override State<_GlassCard> createState() => _GlassCardState();
}
class _GlassCardState extends State<_GlassCard> {
  bool _p = false;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: (_) => setState(() => _p = true),
    onTapUp:   (_) { setState(() => _p = false); widget.onTap(); },
    onTapCancel: () => setState(() => _p = false),
    child: AnimatedScale(
      scale: _p ? 0.95 : 1.0,
      duration: const Duration(milliseconds: 140),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          border: Border.all(
              color: _p ? widget.accent.withOpacity(0.9) : C.border, width: 1.5),
          gradient: LinearGradient(
              begin: Alignment.topLeft, end: Alignment.bottomRight,
              colors: [C.glass, widget.accent.withOpacity(_p ? 0.16 : 0.06)]),
          boxShadow: [BoxShadow(
              color: _p ? widget.accent.withOpacity(0.4) : Colors.black.withOpacity(0.3),
              blurRadius: _p ? 28 : 14, offset: const Offset(0, 6))],
        ),
        padding: const EdgeInsets.all(20),
        child: Row(children: [
          Container(
            width: 58, height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(colors: [
                widget.accent.withOpacity(0.3), widget.accent.withOpacity(0.05)]),
              border: Border.all(color: widget.accent.withOpacity(0.5), width: 1.5),
              boxShadow: [BoxShadow(color: widget.accent.withOpacity(0.35), blurRadius: 14)],
            ),
            child: Icon(widget.icon, color: widget.accent, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.title, style: TextStyle(
                  color: widget.accent, fontSize: 17,
                  fontWeight: FontWeight.w700, letterSpacing: 0.3)),
              const SizedBox(height: 3),
              Text(widget.subtitle, style: const TextStyle(
                  color: C.textSub, fontSize: 13)),
            ],
          )),
          Icon(Icons.arrow_forward_ios_rounded,
              color: widget.accent.withOpacity(0.7), size: 16),
        ]),
      ),
    ),
  );
}

// ─────────────────────────── NEON SHIMMER BUTTON (Stateful Widget 2) ───────────────────────────
class _NeonBtn extends StatefulWidget {
  final VoidCallback onPressed;
  const _NeonBtn({required this.onPressed});
  @override State<_NeonBtn> createState() => _NeonBtnState();
}
class _NeonBtnState extends State<_NeonBtn> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat();
  late final Animation<double> _s =
  Tween<double>(begin: -1.5, end: 2.5)
      .animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
  @override void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: widget.onPressed,
    child: AnimatedBuilder(
      animation: _s,
      builder: (_, __) => Container(
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(colors: [C.pink, C.purple, C.teal]),
          boxShadow: [
            BoxShadow(color: C.purple.withOpacity(0.5), blurRadius: 22, spreadRadius: 2, offset: const Offset(0, 5)),
            BoxShadow(color: C.pink.withOpacity(0.25), blurRadius: 36),
          ],
        ),
        child: Stack(alignment: Alignment.center, children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Transform.translate(
              offset: Offset(_s.value * 280, 0),
              child: Container(width: 70, height: 70,
                  decoration: BoxDecoration(gradient: LinearGradient(colors: [
                    Colors.white.withOpacity(0.0),
                    Colors.white.withOpacity(0.25),
                    Colors.white.withOpacity(0.0),
                  ]))),
            ),
          ),
          const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.rocket_launch_rounded, color: Colors.white, size: 20),
            SizedBox(width: 10),
            Text('Launch Experience', style: TextStyle(
                color: Colors.white, fontSize: 16,
                fontWeight: FontWeight.w800, letterSpacing: 0.8)),
          ]),
        ]),
      ),
    ),
  );
}

// ══════════════════════════════════════════════════════════════════════
//  WELCOME SCREEN
// ══════════════════════════════════════════════════════════════════════
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override State<WelcomeScreen> createState() => _WelcomeScreenState();
}
class _WelcomeScreenState extends State<WelcomeScreen> with TickerProviderStateMixin {
  late final AnimationController _entry =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..forward();
  late final Animation<double>   _fade  = CurvedAnimation(parent: _entry, curve: Curves.easeOut);
  late final Animation<Offset>   _slide =
  Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
      .animate(CurvedAnimation(parent: _entry, curve: Curves.easeOutCubic));
  @override void dispose() { _entry.dispose(); super.dispose(); }

  void _go(String src) => Navigator.push(context, PageRouteBuilder(
    pageBuilder: (_, a, __) => ThirdScreen(source: src),
    transitionsBuilder: (_, a, __, child) => FadeTransition(
      opacity: a,
      child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero)
              .animate(CurvedAnimation(parent: a, curve: Curves.easeOut)),
          child: child),
    ),
    transitionDuration: const Duration(milliseconds: 500),
  ));

  @override
  Widget build(BuildContext context) {
    final sz = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: C.bg,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        title: const Text('Welcome to My App',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 19)),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
                border: Border.all(color: C.border),
                borderRadius: BorderRadius.circular(20), color: C.glass),
            child: const Text('v2.0', style: TextStyle(color: C.textSub, fontSize: 11)),
          ),
        ],
      ),
      // ── BODY: Stack with background + scrollable content ──
      body: Stack(
        children: [
          // gradient bg
          Container(decoration: const BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [C.bg, C.bg2, Color(0xFF0D001F)]))),
          // orbs — use IgnorePointer so they don't block taps
          _Orb(color: C.purple, size: 260, top: -50,              left: -70,            seconds: 4),
          _Orb(color: C.teal,   size: 200, top: sz.height * 0.52, left: sz.width * 0.6, seconds: 5),
          _Orb(color: C.pink,   size: 150, top: sz.height * 0.28, left: sz.width * 0.68,seconds: 6),
          // grid
          Opacity(opacity: 0.04,
              child: CustomPaint(painter: _GridPainter(), size: sz)),
          // scrollable content — THIS prevents all overflow
          SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(22, 20, 22, 30),
                  children: [
                    // ── Hero ──
                    const SizedBox(height: 10),
                    Center(child: Stack(alignment: Alignment.center, children: [
                      _Ring(size: 148, color: C.purple, seconds: 10),
                      _Ring(size: 106, color: C.teal,   seconds: 7),
                      Container(
                        width: 76, height: 76,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const RadialGradient(colors: [Color(0xFF3D0080), Color(0xFF1A0040)]),
                          border: Border.all(color: C.purple.withOpacity(0.7), width: 2),
                          boxShadow: [BoxShadow(color: C.purple.withOpacity(0.6), blurRadius: 28, spreadRadius: 3)],
                        ),
                        child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 34),
                      ),
                    ])),
                    const SizedBox(height: 22),
                    // ── Title ──
                    Center(child: ShaderMask(
                      shaderCallback: (b) => const LinearGradient(
                          colors: [C.teal, C.purple, C.pink]).createShader(b),
                      child: const Text('Welcome',
                          style: TextStyle(fontSize: 46, fontWeight: FontWeight.w900,
                              color: Colors.white, letterSpacing: -1)),
                    )),
                    const Center(child: Text('to My App',
                        style: TextStyle(fontSize: 19, fontWeight: FontWeight.w300,
                            color: C.textSub, letterSpacing: 6))),
                    const SizedBox(height: 10),
                    Center(child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                          border: Border.all(color: C.gold.withOpacity(0.4)),
                          borderRadius: BorderRadius.circular(20),
                          color: C.gold.withOpacity(0.08)),
                      child: const Text('✦  Choose your path below  ✦',
                          style: TextStyle(color: C.gold, fontSize: 12, letterSpacing: 2)),
                    )),
                    const SizedBox(height: 36),
                    // ── Widget 1: Glass Card ──
                    _GlassCard(
                      icon: Icons.explore_rounded,
                      title: 'Explore',
                      subtitle: 'Discover the universe within',
                      accent: C.purple,
                      onTap: () => _go('Explore Card'),
                    ),
                    const SizedBox(height: 14),
                    // ── Widget 2: Neon Button ──
                    _NeonBtn(onPressed: () => _go('Launch Button')),
                    const SizedBox(height: 28),
                    // ── Footer dots ──
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      _dot(C.purple), const SizedBox(width: 8),
                      _dot(C.pink),   const SizedBox(width: 8),
                      _dot(C.teal),
                    ]),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(Color color) => Container(
    width: 6, height: 6,
    decoration: BoxDecoration(shape: BoxShape.circle,
        color: color.withOpacity(0.7),
        boxShadow: [BoxShadow(color: color, blurRadius: 8)]),
  );
}

// ══════════════════════════════════════════════════════════════════════
//  THIRD SCREEN
// ══════════════════════════════════════════════════════════════════════
class ThirdScreen extends StatefulWidget {
  final String source;
  const ThirdScreen({super.key, required this.source});
  @override State<ThirdScreen> createState() => _ThirdScreenState();
}
class _ThirdScreenState extends State<ThirdScreen> with TickerProviderStateMixin {
  late final AnimationController _entry =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 850))..forward();
  late final AnimationController _pulse =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))..repeat(reverse: true);
  late final Animation<double> _fade   = CurvedAnimation(parent: _entry, curve: Curves.easeOut);
  late final Animation<double> _scale  =
  Tween<double>(begin: 0.6, end: 1.0)
      .animate(CurvedAnimation(parent: _entry, curve: Curves.elasticOut));
  late final Animation<double> _glow   =
  Tween<double>(begin: 0.3, end: 1.0)
      .animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut));
  @override void dispose() { _entry.dispose(); _pulse.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final sz = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: C.bg,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: C.border), color: C.glass),
            child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 17),
          ),
        ),
        title: const Text('Third Screen',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 19)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Container(decoration: const BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [Color(0xFF0D0028), C.bg, Color(0xFF001A1A)]))),
          _Orb(color: C.teal, size: 240, top: -40,              left: sz.width * 0.35, seconds: 5),
          _Orb(color: C.pink, size: 190, top: sz.height * 0.57, left: -60,             seconds: 4),
          Opacity(opacity: 0.04, child: CustomPaint(painter: _GridPainter(), size: sz)),

          SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(26, 20, 26, 30),
                children: [
                  const SizedBox(height: 14),
                  // ── Pulsing check icon ──
                  Center(child: ScaleTransition(
                    scale: _scale,
                    child: AnimatedBuilder(
                      animation: _glow,
                      builder: (_, child) => Container(
                        width: 130, height: 130,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(colors: [
                              C.teal.withOpacity(0.28 * _glow.value),
                              Colors.transparent])),
                        child: child,
                      ),
                      child: Container(
                        margin: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                              colors: [Color(0xFF00BFA5), Color(0xFF1565C0)],
                              begin: Alignment.topLeft, end: Alignment.bottomRight),
                          boxShadow: [BoxShadow(color: C.teal.withOpacity(0.55), blurRadius: 28, spreadRadius: 4)],
                        ),
                        child: const Icon(Icons.verified_rounded, color: Colors.white, size: 44),
                      ),
                    ),
                  )),
                  const SizedBox(height: 30),
                  // ── Headline ──
                  Center(child: ShaderMask(
                    shaderCallback: (b) => const LinearGradient(colors: [C.teal, C.purple]).createShader(b),
                    child: const Text('You Made It!',
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900,
                            color: Colors.white, letterSpacing: -0.5)),
                  )),
                  const SizedBox(height: 10),
                  const Center(child: Text('You navigated from the\nWelcome Screen',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: C.textSub, fontSize: 15, height: 1.6))),
                  const SizedBox(height: 24),
                  // ── Source badge ──
                  Center(child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: C.teal.withOpacity(0.4), width: 1.5),
                        gradient: LinearGradient(colors: [
                          C.teal.withOpacity(0.1), C.purple.withOpacity(0.07)])),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.touch_app_rounded, color: C.teal, size: 17),
                      const SizedBox(width: 8),
                      Text('Via: ${widget.source}',
                          style: const TextStyle(color: C.teal, fontWeight: FontWeight.w700,
                              fontSize: 13, letterSpacing: 0.4)),
                    ]),
                  )),
                  const SizedBox(height: 32),
                  // ── Stat cards ──
                  Row(children: [
                    _Stat('∞',    'Possibilities', C.purple),
                    const SizedBox(width: 10),
                    _Stat('100%', 'Awesome',       C.pink),
                    const SizedBox(width: 10),
                    _Stat('✦',   'You Rock',      C.gold),
                  ]),
                  const SizedBox(height: 28),
                  // ── Back button ──
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 58,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(29),
                          border: Border.all(color: C.border, width: 1.5),
                          color: C.glass),
                      child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(Icons.arrow_back_rounded, color: Colors.white, size: 19),
                        SizedBox(width: 8),
                        Text('Back to Welcome',
                            style: TextStyle(color: Colors.white,
                                fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: 0.4)),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────── STAT CARD ───────────────────────────
class _Stat extends StatelessWidget {
  final String value, label; final Color color;
  const _Stat(this.value, this.label, this.color);
  @override
  Widget build(BuildContext context) => Expanded(child: Container(
    padding: const EdgeInsets.symmetric(vertical: 14),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.3), width: 1.4),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [color.withOpacity(0.1), color.withOpacity(0.03)])),
    child: Column(children: [
      Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.w900)),
      const SizedBox(height: 3),
      Text(label, style: const TextStyle(color: C.textSub, fontSize: 10, letterSpacing: 0.4)),
    ]),
  ));
}


//=======================================================================
//=======================================================================

/*
import 'package:flutter/material.dart';

import 'counter_widget.dart';

void main()
{
  runApp(MaterialApp(
      home: CounterWidget()

  ));
}*//*



/////=============================================================
//==========================================================
*/
/*import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_project/main_screen.dart';

void main() {
  runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreenWidget()
  ));
}*/


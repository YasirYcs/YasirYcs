import 'package:flutter/material.dart';
import 'dart:math';

class AnimatedMatrixBackground extends StatefulWidget {
  final Widget? child;
  const AnimatedMatrixBackground({Key? key, this.child}) : super(key: key);

  @override
  State<AnimatedMatrixBackground> createState() => _SimpleAnimatedBackgroundState();
}

class _SimpleAnimatedBackgroundState extends State<AnimatedMatrixBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<ColumnData> _columns;
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 16),
    )..addListener(() => setState(() {}))
      ..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.of(context).size;
    _columns = _generateColumns(size);
  }

  List<ColumnData> _generateColumns(Size size) {
    final count = (size.width / 20).ceil();
    return List.generate(count, (i) {
      return ColumnData(
        x: i * 20.0,
        maxHeight: size.height,
        random: _random,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    if (_columns.isEmpty || _columns.length != (size.width / 20).ceil()) {
      _columns = _generateColumns(size);
    }

    return CustomPaint(
      painter: SimplePainter(columns: _columns),
      child: widget.child ?? Container(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class ColumnData {
  final double x;
  final double maxHeight;
  final Random random;
  double y;
  double speed;

  ColumnData({required this.x, required this.maxHeight, required this.random})
      : y = -random.nextDouble() * maxHeight,
        speed = 30 + random.nextDouble() * 50;

  void update(double dt) {
    y += speed * dt;
    if (y > maxHeight) {
      y = -10 - random.nextDouble() * 50;
      speed = 30 + random.nextDouble() * 50;
    }
  }
}

class SimplePainter extends CustomPainter {
  final List<ColumnData> columns;
  final double dt = 0.016; // ~60 FPS
  final Paint linePaint = Paint()..color = Colors.greenAccent;

  SimplePainter({required this.columns});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = Colors.black);

    for (final col in columns) {
      col.update(dt);
      canvas.drawLine(
        Offset(col.x, col.y),
        Offset(col.x, col.y + 10),
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

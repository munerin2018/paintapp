// =============================================================
// canvas_painter.dart
// キャンバスの描画担当（CustomPainter）。
//   ・各ストロークを、点をつないだ線として描く
//   ・描画中のストロークも一緒に描く
// 座標は DrawPoint をそのまま画面座標として使います（等倍）。
// =============================================================

import 'package:flutter/material.dart';

import 'models.dart';

class CanvasPainter extends CustomPainter {
  final List<Stroke> strokes; // 確定した線
  final Stroke? current; // 描いている途中の線

  CanvasPainter({required this.strokes, required this.current});

  @override
  void paint(Canvas canvas, Size size) {
    // 背景（白い紙）
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);

    for (final s in strokes) {
      _drawStroke(canvas, s);
    }
    if (current != null) _drawStroke(canvas, current!);
  }

  void _drawStroke(Canvas canvas, Stroke s) {
    if (s.points.isEmpty) return;
    final paint = Paint()
      ..color = Color(s.colorValue)
      ..strokeWidth = s.width
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    if (s.points.length == 1) {
      // 点だけ（タップ）なら丸を打つ
      final p = s.points.first;
      canvas.drawCircle(Offset(p.x, p.y), s.width / 2,
          Paint()..color = Color(s.colorValue));
      return;
    }
    final path = Path()..moveTo(s.points.first.x, s.points.first.y);
    for (final p in s.points.skip(1)) {
      path.lineTo(p.x, p.y);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CanvasPainter oldDelegate) => true;
}

// =============================================================
// models.dart
// お絵描きソフトのデータ定義。
//   ・ストローク（線）の管理ロジックは logic.dart
//   ・画面・描画は paint_screen.dart / canvas_painter.dart
// 座標は自前の DrawPoint で持ち、Flutter 非依存にしてテスト可能にしています。
// =============================================================

// 1つの点（キャンバス上の座標）。
class DrawPoint {
  final double x;
  final double y;
  const DrawPoint(this.x, this.y);
}

// 1本の線（ストローク）。
//   points     … 通った点の並び
//   colorValue … 色（0xAARRGGBB）。消しゴムは背景色を使う。
//   width      … 線の太さ
class Stroke {
  final List<DrawPoint> points;
  final int colorValue;
  final double width;

  Stroke({
    required this.colorValue,
    required this.width,
    List<DrawPoint>? points,
  }) : points = points ?? [];
}

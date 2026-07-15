// =============================================================
// logic.dart
// お絵描きの線（ストローク）の管理（純粋なロジック）。
//   ・点を足す
//   ・1つ前に戻す（undo）／全消去
//   ・点の総数を数える
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'models.dart';

// ストロークに点を1つ足す（stroke を直接書き換える）。
void addPoint(Stroke stroke, double x, double y) {
  stroke.points.add(DrawPoint(x, y));
}

// 直前のストロークを取り消した新しいリストを返す（空なら空のまま）。
List<Stroke> undo(List<Stroke> strokes) {
  if (strokes.isEmpty) return [];
  return strokes.sublist(0, strokes.length - 1);
}

// すべての点の数を数える（描いた量の目安）。
int totalPoints(List<Stroke> strokes) {
  int n = 0;
  for (final s in strokes) {
    n += s.points.length;
  }
  return n;
}

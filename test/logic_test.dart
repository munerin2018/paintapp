// ロジック（logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:paintapp/app/logic.dart';
import 'package:paintapp/app/models.dart';

void main() {
  group('点の追加', () {
    test('点が増える', () {
      final s = Stroke(colorValue: 0xFF000000, width: 4);
      addPoint(s, 1, 2);
      addPoint(s, 3, 4);
      expect(s.points.length, 2);
      expect(s.points.first.x, 1);
      expect(s.points.last.y, 4);
    });
  });

  group('取り消し', () {
    test('直前のストロークを消す', () {
      final list = [
        Stroke(colorValue: 0xFF000000, width: 4),
        Stroke(colorValue: 0xFFFF0000, width: 4),
      ];
      final after = undo(list);
      expect(after.length, 1);
      expect(after.first.colorValue, 0xFF000000);
    });
    test('空なら空のまま', () {
      expect(undo(<Stroke>[]), isEmpty);
    });
  });

  group('点の総数', () {
    test('全ストロークの点を合計', () {
      final a = Stroke(colorValue: 0, width: 1, points: const [DrawPoint(0, 0), DrawPoint(1, 1)]);
      final b = Stroke(colorValue: 0, width: 1, points: const [DrawPoint(2, 2)]);
      expect(totalPoints([a, b]), 3);
    });
  });
}

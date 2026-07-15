// 画面が表示されることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:paintapp/main.dart';

void main() {
  testWidgets('タイトルと太さスライダーが表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const PaintApp());
    await tester.pump();

    expect(find.text('お絵描きソフト'), findsOneWidget);
    expect(find.text('太さ'), findsOneWidget);
  });
}

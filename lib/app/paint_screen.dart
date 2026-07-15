// =============================================================
// paint_screen.dart
// お絵描きソフト本体（画面・入力・ツール）。
//   ・ドラッグで線を描く
//   ・色・太さの変更、消しゴム、取り消し、全消去
// 線の管理は logic.dart、描画は canvas_painter.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';

import 'canvas_painter.dart';
import 'logic.dart';
import 'models.dart';

class PaintScreen extends StatefulWidget {
  const PaintScreen({super.key});

  @override
  State<PaintScreen> createState() => _PaintScreenState();
}

class _PaintScreenState extends State<PaintScreen> {
  static const int _white = 0xFFFFFFFF; // 背景色（消しゴム用）

  List<Stroke> _strokes = [];
  Stroke? _current;
  int _color = 0xFF000000; // 現在のペン色（黒）
  double _width = 4; // 線の太さ
  bool _eraser = false; // 消しゴムモード

  // パレットの色
  static const _palette = [
    0xFF000000, 0xFFE53935, 0xFF1E88E5, 0xFF43A047,
    0xFFFDD835, 0xFFFB8C00, 0xFF8E24AA,
  ];

  // 描き始め
  void _start(Offset p) {
    _current = Stroke(
      colorValue: _eraser ? _white : _color,
      width: _eraser ? _width * 3 : _width, // 消しゴムは太め
    );
    addPoint(_current!, p.dx, p.dy);
    setState(() {});
  }

  // 描いている途中
  void _move(Offset p) {
    if (_current == null) return;
    addPoint(_current!, p.dx, p.dy);
    setState(() {});
  }

  // 描き終わり → 確定
  void _end() {
    if (_current != null) {
      _strokes = [..._strokes, _current!];
      _current = null;
      setState(() {});
    }
  }

  void _undo() => setState(() => _strokes = undo(_strokes));
  void _clear() => setState(() {
        _strokes = [];
        _current = null;
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('お絵描きソフト'),
        actions: [
          IconButton(onPressed: _undo, icon: const Icon(Icons.undo), tooltip: '取り消し'),
          IconButton(onPressed: _clear, icon: const Icon(Icons.delete), tooltip: '全消去'),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _buildCanvas()),
          _buildToolbar(),
        ],
      ),
    );
  }

  Widget _buildCanvas() {
    return GestureDetector(
      onPanStart: (d) => _start(d.localPosition),
      onPanUpdate: (d) => _move(d.localPosition),
      onPanEnd: (_) => _end(),
      // タップ（点）にも対応
      onTapDown: (d) => _start(d.localPosition),
      onTapUp: (_) => _end(),
      child: Container(
        color: Colors.white,
        child: CustomPaint(
          painter: CanvasPainter(strokes: _strokes, current: _current),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }

  Widget _buildToolbar() {
    return Container(
      color: Colors.grey.shade100,
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 色パレット＋消しゴム
          Row(
            children: [
              ..._palette.map((c) => _colorDot(c)),
              const Spacer(),
              // 消しゴムトグル
              IconButton(
                onPressed: () => setState(() => _eraser = !_eraser),
                icon: Icon(Icons.cleaning_services,
                    color: _eraser ? Colors.blue : Colors.grey),
                tooltip: '消しゴム',
              ),
            ],
          ),
          // 太さ
          Row(
            children: [
              const Text('太さ'),
              Expanded(
                child: Slider(
                  value: _width,
                  min: 1,
                  max: 24,
                  onChanged: (v) => setState(() => _width = v),
                ),
              ),
              Text(_width.toStringAsFixed(0)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _colorDot(int c) {
    final selected = !_eraser && c == _color;
    return GestureDetector(
      onTap: () => setState(() {
        _color = c;
        _eraser = false; // 色を選んだら消しゴム解除
      }),
      child: Container(
        width: 30,
        height: 30,
        margin: const EdgeInsets.only(right: 6),
        decoration: BoxDecoration(
          color: Color(c),
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? Colors.amber : Colors.grey,
            width: selected ? 3 : 1,
          ),
        ),
      ),
    );
  }
}

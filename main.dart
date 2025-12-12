import 'package:flutter/material.dart';

void main() {
  runApp(const PixelDigitApp());
}

class PixelDigitApp extends StatelessWidget {
  const PixelDigitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: PixelDigitScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PixelDigitScreen extends StatelessWidget {
  const PixelDigitScreen({super.key});

  static const double pixelSize = 25.0;
  static const double borderWidth = 2.0;
  static const double borderRadius = 12.5;
  static const Color pixelColor = Colors.blue;
  static const Color borderColor = Colors.black;
  static const double gap = 6.0;


  final List<List<int>> _pattern7 = const [
    [1, 1, 1, 1, 1],
    [0, 0, 0, 0, 1],
    [0, 0, 0, 0, 1],
    [0, 0, 0, 1, 0],
    [0, 0, 1, 0, 0],
    [0, 1, 0, 0, 0],
    [1, 0, 0, 0, 0],
  ];

  Widget _pixel(bool on) {
    return Container(
      width: pixelSize,
      height: pixelSize,
      decoration: BoxDecoration(
        color: on ? pixelColor : Colors.transparent,
        border: Border.all(color: borderColor, width: borderWidth),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Піксельна цифра — варіант 7'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const Expanded(child: SizedBox()),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: _pattern7.map((row) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < row.length; i++) ...[
                      _pixel(row[i] == 1),
                      if (i != row.length - 1) SizedBox(width: gap),
                    ],
                  ],
                );
              }).toList(),
            ),
          ),
          const Expanded(child: SizedBox()),
        ],
      ),
    );
  }
}
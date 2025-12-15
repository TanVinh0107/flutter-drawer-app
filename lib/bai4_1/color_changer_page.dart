import 'dart:math';
import 'package:flutter/material.dart';

class ColorChangerPage extends StatefulWidget {
  const ColorChangerPage({super.key});

  @override
  State<ColorChangerPage> createState() => _ColorChangerPageState();
}

class _ColorChangerPageState extends State<ColorChangerPage> {
  final List<Map<String, dynamic>> colorList = [
    {"color": Colors.red, "name": "Đỏ"},
    {"color": Colors.blue, "name": "Xanh dương"},
    {"color": Colors.green, "name": "Xanh lá"},
    {"color": Colors.yellow, "name": "Vàng"},
    {"color": Colors.orange, "name": "Cam"},
    {"color": Colors.purple, "name": "Tím"},
    {"color": Colors.pink, "name": "Hồng"},
    {"color": Colors.brown, "name": "Nâu"},
  ];

  Color currentColor = Colors.purple;
  String currentName = "Tím";

  void changeColor() {
    final randomItem = colorList[Random().nextInt(colorList.length)];
    setState(() {
      currentColor = randomItem["color"];
      currentName = randomItem["name"];
    });
  }

  void resetColor() {
    setState(() {
      currentColor = Colors.purple;
      currentName = "Tím";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentColor,
      appBar: AppBar(
        title: const Text("Bài 4.1 - Đổi màu nền"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Màu hiện tại",
              style: TextStyle(fontSize: 26, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              currentName,
              style: const TextStyle(fontSize: 23, color: Colors.white),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: changeColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Đổi màu"),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: resetColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Đặt lại"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

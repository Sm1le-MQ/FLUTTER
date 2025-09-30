import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(TriangleAreaApp());
}

class TriangleAreaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Вычисление площади треугольника',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TriangleAreaPage(),
    );
  }
}

class TriangleAreaPage extends StatefulWidget {
  @override
  _TriangleAreaPageState createState() => _TriangleAreaPageState();
}

class _TriangleAreaPageState extends State<TriangleAreaPage> {
  final _sideAController = TextEditingController();
  final _sideBController = TextEditingController();
  final _angleController = TextEditingController();

  double? _result;

  void _calculateArea() {
    final sideA = double.tryParse(_sideAController.text.replaceAll(",", "."));
    final sideB = double.tryParse(_sideBController.text.replaceAll(",", "."));
    final angle = double.tryParse(_angleController.text.replaceAll(",", "."));

    if (sideA != null && sideB != null && angle != null) {
      double angleRad = angle * pi / 180; // радианға түрлендіру
      double area = 0.5 * sideA * sideB * sin(angleRad);

      setState(() {
        _result = area;
      });
    } else {
      setState(() {
        _result = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Вычисление площади треугольника"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Введите длины двух сторон (см):",
                style: TextStyle(fontSize: 16)),
            TextField(
              controller: _sideAController,
              decoration: InputDecoration(
                labelText: "Сторона a",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            TextField(
              controller: _sideBController,
              decoration: InputDecoration(
                labelText: "Сторона b",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            Text("Введите угол между сторонами (°):",
                style: TextStyle(fontSize: 16)),
            TextField(
              controller: _angleController,
              decoration: InputDecoration(
                labelText: "Угол (градусы)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: _calculateArea,
                child: Text("Рассчитать"),
              ),
            ),
            SizedBox(height: 20),
            if (_result != null)
              Text(
                "Площадь треугольника: ${_result!.toStringAsFixed(2)} кв.см",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}

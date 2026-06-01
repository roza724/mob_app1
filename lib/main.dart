import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class Dimens {
  static const double padding = 16.0;
  static const double fontSize = 18.0;
}

class AppStyles {
  static final ButtonStyle circleButton = ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.black,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    minimumSize: const Size(double.infinity, 50),
  );

  static final ButtonStyle squareButton = ElevatedButton.styleFrom(
    backgroundColor: Colors.green,
    foregroundColor: Colors.black,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    minimumSize: const Size(double.infinity, 50),
  );

  static final ButtonStyle triangleButton = ElevatedButton.styleFrom(
    backgroundColor: Colors.orange,
    foregroundColor: Colors.black,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    minimumSize: const Size(double.infinity, 50),
  );

  static final ButtonStyle rectangleButton = ElevatedButton.styleFrom(
    backgroundColor: Colors.purple,
    foregroundColor: Colors.black,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    minimumSize: const Size(double.infinity, 50),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор площі',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ShapeCalculator(),
    );
  }
}

class ShapeCalculator extends StatelessWidget {
  const ShapeCalculator({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Калькулятор площі"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Коло"),
              Tab(text: "Квадрат"),
              Tab(text: "Трикутник"),
              Tab(text: "Прямокутник"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            CircleFragment(),
            SquareFragment(),
            TriangleFragment(),
            RectangleFragment(),
          ],
        ),
      ),
    );
  }
}

// 🔹 Коло
class CircleFragment extends StatefulWidget {
  const CircleFragment({super.key});
  @override
  State<CircleFragment> createState() => _CircleFragmentState();
}

class _CircleFragmentState extends State<CircleFragment> {
  final TextEditingController _radiusController = TextEditingController();
  final TextEditingController _circumferenceController = TextEditingController();
  String _result = "";

  void _calculateByRadius() {
    final r = double.tryParse(_radiusController.text);
    if (r != null) {
      setState(() {
        _result = "Площа (за радіусом): ${(pi * r * r).toStringAsFixed(2)}";
      });
    }
  }

  void _calculateByCircumference() {
    final c = double.tryParse(_circumferenceController.text);
    if (c != null) {
      setState(() {
        _result = "Площа (за довжиною кола): ${(c * c / (4 * pi)).toStringAsFixed(2)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimens.padding),
      child: Column(
        children: [
          TextField(
            controller: _radiusController,
            decoration: const InputDecoration(labelText: "Радіус"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: Dimens.padding),
          ElevatedButton(
            style: AppStyles.circleButton,
            onPressed: _calculateByRadius,
            child: const Text("Обчислити"),
          ),
          const SizedBox(height: Dimens.padding),
          TextField(
            controller: _circumferenceController,
            decoration: const InputDecoration(labelText: "Довжина кола"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: Dimens.padding),
          ElevatedButton(
            style: AppStyles.circleButton,
            onPressed: _calculateByCircumference,
            child: const Text("Обчислити"),
          ),
          const SizedBox(height: Dimens.padding),
          Text(_result, style: const TextStyle(fontSize: Dimens.fontSize)),
        ],
      ),
    );
  }
}

// 🔹 Квадрат
class SquareFragment extends StatefulWidget {
  const SquareFragment({super.key});
  @override
  State<SquareFragment> createState() => _SquareFragmentState();
}

class _SquareFragmentState extends State<SquareFragment> {
  final TextEditingController _sideController = TextEditingController();
  String _result = "";

  void _calculateArea() {
    final a = double.tryParse(_sideController.text);
    if (a != null) {
      setState(() {
        _result = "Площа: ${(a * a).toStringAsFixed(2)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimens.padding),
      child: Column(
        children: [
          TextField(
            controller: _sideController,
            decoration: const InputDecoration(labelText: "Сторона"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: Dimens.padding),
          ElevatedButton(
            style: AppStyles.squareButton,
            onPressed: _calculateArea,
            child: const Text("Обчислити"),
          ),
          const SizedBox(height: Dimens.padding),
          Text(_result, style: const TextStyle(fontSize: Dimens.fontSize)),
        ],
      ),
    );
  }
}

// 🔹 Трикутник
class TriangleFragment extends StatefulWidget {
  const TriangleFragment({super.key});
  @override
  State<TriangleFragment> createState() => _TriangleFragmentState();
}

class _TriangleFragmentState extends State<TriangleFragment> {
  final TextEditingController _baseController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _aController = TextEditingController();
  final TextEditingController _bController = TextEditingController();
  final TextEditingController _cController = TextEditingController();
  String _result = "";

  void _calculateByBaseHeight() {
    final b = double.tryParse(_baseController.text);
    final h = double.tryParse(_heightController.text);
    if (b != null && h != null) {
      setState(() {
        _result = "Площа (за основою і висотою): ${(0.5 * b * h).toStringAsFixed(2)}";
      });
    }
  }

  void _calculateByHeron() {
    final a = double.tryParse(_aController.text);
    final b = double.tryParse(_bController.text);
    final c = double.tryParse(_cController.text);
    if (a != null && b != null && c != null) {
      final p = (a + b + c) / 2;
      final area = sqrt(p * (p - a) * (p - b) * (p - c));
      setState(() {
        _result = "Площа (за Героном): ${area.toStringAsFixed(2)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(Dimens.padding),
      child: Column(
        children: [
          TextField(
            controller: _baseController,
            decoration: const InputDecoration(labelText: "Основа"),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _heightController,
            decoration: const InputDecoration(labelText: "Висота"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: Dimens.padding),
          ElevatedButton(
            style: AppStyles.triangleButton,
            onPressed: _calculateByBaseHeight,
            child: const Text("Обчислити"),
          ),
          const Divider(height: 40),
          TextField(
            controller: _aController,
            decoration: const InputDecoration(labelText: "Сторона a"),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _bController,
            decoration: const InputDecoration(labelText: "Сторона b"),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _cController,
            decoration: const InputDecoration(labelText: "Сторона c"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: Dimens.padding),
          ElevatedButton(
            style: AppStyles.triangleButton,
            onPressed: _calculateByHeron,
            child: const Text("Обчислити"),
          ),
          const SizedBox(height: Dimens.padding),
          Text(_result, style: const TextStyle(fontSize: Dimens.fontSize)),
        ],
      ),
    );
  }
}

class RectangleFragment extends StatefulWidget {
  const RectangleFragment({super.key});
  @override
  State<RectangleFragment> createState() => _RectangleFragmentState();
}

class _RectangleFragmentState extends State<RectangleFragment> {
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _widthController = TextEditingController();
  String _result = "";

  void _calculateArea() {
    final l = double.tryParse(_lengthController.text);
    final w = double.tryParse(_widthController.text);
    if (l != null && w != null) {
      setState(() {
        _result = "Площа: ${(l * w).toStringAsFixed(2)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimens.padding),
      child: Column(
        children: [
          TextField(
            controller: _lengthController,
            decoration: const InputDecoration(labelText: "Довжина"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: Dimens.padding),
          TextField(
            controller: _widthController,
            decoration: const InputDecoration(labelText: "Ширина"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: Dimens.padding),
          ElevatedButton(
            style: AppStyles.rectangleButton,
            onPressed: _calculateArea,
            child: const Text("Обчислити"),
          ),
          const SizedBox(height: Dimens.padding),
          Text(_result, style: const TextStyle(fontSize: Dimens.fontSize)),
        ],
      ),
    );
  }
}
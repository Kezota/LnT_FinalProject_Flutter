import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:lnt_finalproject_flutter/widgets/calculator_card.dart';
import 'package:lnt_finalproject_flutter/widgets/feature_shell.dart';

class AreaCalculatorPage extends StatefulWidget {
  const AreaCalculatorPage({super.key});

  @override
  State<AreaCalculatorPage> createState() => _AreaCalculatorPageState();
}

class _AreaCalculatorPageState extends State<AreaCalculatorPage> {
  final _squareSideController = TextEditingController();
  final _triangleBaseController = TextEditingController();
  final _triangleHeightController = TextEditingController();
  final _circleRadiusController = TextEditingController();

  double? _squareArea;
  double? _triangleArea;
  double? _circleArea;

  @override
  void dispose() {
    _squareSideController.dispose();
    _triangleBaseController.dispose();
    _triangleHeightController.dispose();
    _circleRadiusController.dispose();
    super.dispose();
  }

  double? _readNumber(TextEditingController controller) {
    return double.tryParse(controller.text.trim());
  }

  void _calculateSquare() {
    final side = _readNumber(_squareSideController);
    if (side == null) return;
    setState(() => _squareArea = side * side);
  }

  void _calculateTriangle() {
    final base = _readNumber(_triangleBaseController);
    final height = _readNumber(_triangleHeightController);
    if (base == null || height == null) return;
    setState(() => _triangleArea = 0.5 * base * height);
  }

  void _calculateCircle() {
    final radius = _readNumber(_circleRadiusController);
    if (radius == null) return;
    setState(() => _circleArea = math.pi * radius * radius);
  }

  @override
  Widget build(BuildContext context) {
    return FeatureShell(
      title: 'Area Calculator',
      subtitle: 'Hitung luas persegi, segitiga, dan lingkaran.',
      child: Column(
        children: [
          CalculatorCard(
            title: 'Persegi',
            inputs: [
              TextFormField(
                controller: _squareSideController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Sisi'),
              ),
            ],
            result: _squareArea == null
                ? 'Masukkan sisi lalu hitung.'
                : 'Luas: ${_squareArea!.toStringAsFixed(2)}',
            buttonText: 'Hitung Persegi',
            onPressed: _calculateSquare,
            icon: Icons.crop_square_rounded,
          ),
          const SizedBox(height: 16),
          CalculatorCard(
            title: 'Segitiga',
            inputs: [
              TextFormField(
                controller: _triangleBaseController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Alas'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _triangleHeightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tinggi'),
              ),
            ],
            result: _triangleArea == null
                ? 'Masukkan alas dan tinggi.'
                : 'Luas: ${_triangleArea!.toStringAsFixed(2)}',
            buttonText: 'Hitung Segitiga',
            onPressed: _calculateTriangle,
            icon: Icons.change_history_rounded,
          ),
          const SizedBox(height: 16),
          CalculatorCard(
            title: 'Lingkaran',
            inputs: [
              TextFormField(
                controller: _circleRadiusController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Jari-jari'),
              ),
            ],
            result: _circleArea == null
                ? 'Masukkan jari-jari.'
                : 'Luas: ${_circleArea!.toStringAsFixed(2)}',
            buttonText: 'Hitung Lingkaran',
            onPressed: _calculateCircle,
            icon: Icons.circle_outlined,
          ),
        ],
      ),
    );
  }
}

import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:lnt_finalproject_flutter/widgets/calculator_card.dart';
import 'package:lnt_finalproject_flutter/widgets/feature_shell.dart';

class VolumeCalculatorPage extends StatefulWidget {
  const VolumeCalculatorPage({super.key});

  @override
  State<VolumeCalculatorPage> createState() => _VolumeCalculatorPageState();
}

class _VolumeCalculatorPageState extends State<VolumeCalculatorPage> {
  final _blockLengthController = TextEditingController();
  final _blockWidthController = TextEditingController();
  final _blockHeightController = TextEditingController();

  final _pyramidLengthController = TextEditingController();
  final _pyramidWidthController = TextEditingController();
  final _pyramidHeightController = TextEditingController();

  final _cylinderRadiusController = TextEditingController();
  final _cylinderHeightController = TextEditingController();

  double? _blockVolume;
  double? _pyramidVolume;
  double? _cylinderVolume;

  @override
  void dispose() {
    _blockLengthController.dispose();
    _blockWidthController.dispose();
    _blockHeightController.dispose();
    _pyramidLengthController.dispose();
    _pyramidWidthController.dispose();
    _pyramidHeightController.dispose();
    _cylinderRadiusController.dispose();
    _cylinderHeightController.dispose();
    super.dispose();
  }

  double? _readNumber(TextEditingController controller) {
    return double.tryParse(controller.text.trim());
  }

  void _calculateBlock() {
    final length = _readNumber(_blockLengthController);
    final width = _readNumber(_blockWidthController);
    final height = _readNumber(_blockHeightController);
    if (length == null || width == null || height == null) return;
    setState(() => _blockVolume = length * width * height);
  }

  void _calculatePyramid() {
    final length = _readNumber(_pyramidLengthController);
    final width = _readNumber(_pyramidWidthController);
    final height = _readNumber(_pyramidHeightController);
    if (length == null || width == null || height == null) return;
    setState(() => _pyramidVolume = (length * width * height) / 3);
  }

  void _calculateCylinder() {
    final radius = _readNumber(_cylinderRadiusController);
    final height = _readNumber(_cylinderHeightController);
    if (radius == null || height == null) return;
    setState(() => _cylinderVolume = math.pi * radius * radius * height);
  }

  @override
  Widget build(BuildContext context) {
    return FeatureShell(
      title: 'Volume Calculator',
      subtitle: 'Hitung volume balok, piramid, dan tabung.',
      child: Column(
        children: [
          CalculatorCard(
            title: 'Balok',
            inputs: [
              TextFormField(
                controller: _blockLengthController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Panjang'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _blockWidthController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Lebar'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _blockHeightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tinggi'),
              ),
            ],
            result: _blockVolume == null
                ? 'Masukkan semua ukuran balok.'
                : 'Volume: ${_blockVolume!.toStringAsFixed(2)}',
            buttonText: 'Hitung Balok',
            onPressed: _calculateBlock,
            icon: Icons.view_in_ar_rounded,
          ),
          const SizedBox(height: 16),
          CalculatorCard(
            title: 'Piramid',
            inputs: [
              TextFormField(
                controller: _pyramidLengthController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Panjang alas'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _pyramidWidthController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Lebar alas'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _pyramidHeightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tinggi'),
              ),
            ],
            result: _pyramidVolume == null
                ? 'Masukkan ukuran piramid.'
                : 'Volume: ${_pyramidVolume!.toStringAsFixed(2)}',
            buttonText: 'Hitung Piramid',
            onPressed: _calculatePyramid,
            icon: Icons.change_history_rounded,
          ),
          const SizedBox(height: 16),
          CalculatorCard(
            title: 'Tabung',
            inputs: [
              TextFormField(
                controller: _cylinderRadiusController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Jari-jari'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cylinderHeightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tinggi'),
              ),
            ],
            result: _cylinderVolume == null
                ? 'Masukkan jari-jari dan tinggi.'
                : 'Volume: ${_cylinderVolume!.toStringAsFixed(2)}',
            buttonText: 'Hitung Tabung',
            onPressed: _calculateCylinder,
            icon: Icons.water_drop_outlined,
          ),
        ],
      ),
    );
  }
}

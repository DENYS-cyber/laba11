import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/corner_provider.dart';

class SlidersSection extends StatelessWidget {
  const SlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CornerProvider>();

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _sliderCard(
                label: "TL",
                value: provider.topLeft,
                onChanged: context.read<CornerProvider>().setTopLeft,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _sliderCard(
                label: "TR",
                value: provider.topRight,
                onChanged: context.read<CornerProvider>().setTopRight,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _sliderCard(
                label: "BL",
                value: provider.bottomLeft,
                onChanged: context.read<CornerProvider>().setBottomLeft,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _sliderCard(
                label: "BR",
                value: provider.bottomRight,
                onChanged: context.read<CornerProvider>().setBottomRight,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _sliderCard({
    required String label,
    required double value,
    required Function(double) onChanged,
  }) {
    return Column(
      children: [
        Text(
          "$label: ${value.toStringAsFixed(2)}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        Slider(
          value: value,
          min: 0,
          max: 80,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

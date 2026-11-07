import 'package:flutter/material.dart';
import '../../../configs/configs.dart';

class ToolsAndTechnologies extends StatelessWidget {
  const ToolsAndTechnologies(
      {super.key,
      required this.stickController,
      required this.textController,
      required this.techController});
  final AnimationController stickController;
  final AnimationController textController;
  final AnimationController techController;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('TOOLS & SKILLS',
              style: TextStyle(
                  fontSize: 13, letterSpacing: 2, fontWeight: FontWeight.w600)),
          const SizedBox(height: 24),
          const Text('Practical tools for reliable software',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600)),
          const SizedBox(height: 24),
          _skills(ksMobile, ksMobileTech),
          const SizedBox(height: 24),
          _skills(ksWebAndOther, [...ksWebTech, ...ksotherWebTech]),
        ],
      );

  Widget _skills(String heading, List<String> skills) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          const SizedBox(height: 12),
          Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final skill in skills) Chip(label: Text(skill))]),
        ],
      );
}

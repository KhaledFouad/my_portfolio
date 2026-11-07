import 'package:flutter/material.dart';
import 'package:khaled_fouad/presentation/configs/constant_strings.dart';
import 'package:khaled_fouad/presentation/route/routes.dart';
import 'package:khaled_fouad/presentation/widgets/project_card.dart';

class ShowcaseProjectsPage extends StatelessWidget {
  const ShowcaseProjectsPage({super.key});
  @override
  Widget build(BuildContext context) => Center(
          child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('SELECTED WORK',
                  style: TextStyle(fontSize: 12, letterSpacing: 2)),
              const SizedBox(height: 16),
              const Text('From test cases to real applications',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              const Text(
                  'A selection of my testing projects and Flutter development work.',
                  style: TextStyle(fontSize: 16, height: 1.8)),
              const SizedBox(height: 32),
              ProjectGrid(projects: ksShowcaseProjects.take(3).toList()),
              const SizedBox(height: 32),
              OutlinedButton.icon(
                  onPressed: () =>
                      Navigator.pushNamed(context, Routes.projects),
                  label: const Text('Browse all projects'),
                  icon: const Icon(Icons.arrow_forward)),
            ])),
      ));
}

import 'package:flutter/material.dart';
import 'package:khaled_fouad/presentation/configs/constant_strings.dart';
import 'package:khaled_fouad/presentation/widgets/project_card.dart';

class ProjectListPage extends StatefulWidget {
  const ProjectListPage({super.key});
  @override
  State<ProjectListPage> createState() => _ProjectListPageState();
}

class _ProjectListPageState extends State<ProjectListPage> {
  String filter = 'All';
  @override
  Widget build(BuildContext context) {
    final projects = ksShowcaseProjects
        .where((project) =>
            filter == 'All' ||
            (filter == 'Testing' ? project.isTesting : !project.isTesting))
        .toList();
    return Center(
        child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1200),
      child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 120, 24, 64),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('MY PROJECTS',
                style: TextStyle(fontSize: 12, letterSpacing: 2)),
            const SizedBox(height: 16),
            const Text('Testing & building software',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            const Text(
                'Explore UI automation, API and database testing, alongside the applications I have built.',
                style: TextStyle(fontSize: 16, height: 1.8)),
            const SizedBox(height: 24),
            Wrap(spacing: 12, runSpacing: 12, children: [
              for (final value in ['All', 'Testing', 'Applications'])
                ChoiceChip(
                    label: Text(value),
                    selected: filter == value,
                    onSelected: (_) => setState(() => filter = value)),
            ]),
            const SizedBox(height: 32),
            ProjectGrid(projects: projects),
          ])),
    ));
  }
}

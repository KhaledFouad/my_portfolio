import 'package:flutter/material.dart';
import 'package:khaled_fouad/data/model/showcase_project.dart';
import 'package:khaled_fouad/presentation/configs/constant_colors.dart';
import 'package:khaled_fouad/presentation/route/routes.dart';

class ProjectCover extends StatelessWidget {
  const ProjectCover({super.key, required this.project});
  final ShowcaseProject project;

  @override
  Widget build(BuildContext context) {
    if (project.image.isNotEmpty) {
      return Container(
        color: const Color(0xFFEAE2D6),
        padding: const EdgeInsets.all(16),
        alignment: Alignment.center,
        child: Image.asset(project.image,
            fit: BoxFit.contain, semanticLabel: '${project.title} interface'),
      );
    }
    final tools = project.tech.contents;
    return Container(
      color: kSecondary,
      padding: const EdgeInsets.all(24),
      child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(
            tools.contains('Postman')
                ? Icons.api
                : tools.contains('SQL')
                    ? Icons.storage_rounded
                    : Icons.fact_check_outlined,
            size: 48,
            color: const Color(0xFF294237)),
        const SizedBox(height: 16),
        Text(tools.take(3).join(' / '),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ])),
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});
  final ShowcaseProject project;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.black12)),
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: () => Navigator.pushNamed(
              context, '${Routes.projectDetails}/${project.slug}'),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
                height: 220,
                width: double.infinity,
                child: ProjectCover(project: project)),
            Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          project.isTesting
                              ? 'SOFTWARE TESTING'
                              : 'APPLICATION',
                          style: const TextStyle(
                              fontSize: 11,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF294237))),
                      const SizedBox(height: 12),
                      Text(project.title,
                          style: const TextStyle(
                              fontSize: 21, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 12),
                      Text(project.shortDescription,
                          style: const TextStyle(fontSize: 14, height: 1.6)),
                      const SizedBox(height: 24),
                      const Row(children: [
                        Text('Explore project'),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded, size: 18)
                      ]),
                    ])),
          ]),
        ),
      ),
    );
  }
}

class ProjectGrid extends StatelessWidget {
  const ProjectGrid({super.key, required this.projects});
  final List<ShowcaseProject> projects;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, size) {
        final columns = size.maxWidth >= 1000
            ? 3
            : size.maxWidth >= 650
                ? 2
                : 1;
        final width = (size.maxWidth - 24 * (columns - 1)) / columns;
        return Wrap(spacing: 24, runSpacing: 24, children: [
          for (final project in projects)
            SizedBox(width: width, child: ProjectCard(project: project)),
        ]);
      });
}

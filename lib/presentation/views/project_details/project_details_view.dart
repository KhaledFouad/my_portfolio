import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:khaled_fouad/data/model/showcase_project.dart';
import 'package:khaled_fouad/presentation/configs/constant_colors.dart';
import 'package:khaled_fouad/presentation/route/routes.dart';
import 'package:khaled_fouad/presentation/widgets/project_card.dart';

class ProjectDetailsView extends StatelessWidget {
  const ProjectDetailsView({super.key, required this.project});
  final ShowcaseProject project;

  void _back(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, Routes.projects);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: kPrimary,
        appBar: AppBar(
          leading: IconButton(
              tooltip: 'Back to projects',
              onPressed: () => _back(context),
              icon: const Icon(Icons.arrow_back)),
          title: Text(project.title),
        ),
        body: SingleChildScrollView(
            child: Center(
                child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        project.isTesting
                            ? 'SOFTWARE TESTING'
                            : 'APPLICATION SHOWCASE',
                        style: const TextStyle(
                            letterSpacing: 2,
                            fontSize: 12,
                            color: Color(0xFF294237),
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 16),
                    Text(project.title,
                        style: const TextStyle(
                            fontSize: 36, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 20),
                    SelectableText(project.description,
                        style: const TextStyle(fontSize: 17, height: 1.8)),
                    const SizedBox(height: 24),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final tag in project.tags.contents)
                        Chip(label: Text(tag)),
                    ]),
                    const SizedBox(height: 24),
                    const Text('Tools & technologies',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    Text(project.tech.contents.join(' / '),
                        style: const TextStyle(fontSize: 15, height: 1.8)),
                    if (project.link.isLink == true &&
                        project.link.contents.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      Wrap(spacing: 12, runSpacing: 12, children: [
                        for (final link in project.link.contents)
                          OutlinedButton.icon(
                              icon: const Icon(Icons.open_in_new, size: 18),
                              label: Text(link.contains('github.com')
                                  ? 'View repository'
                                  : 'View project files'),
                              onPressed: () async {
                                final opened = await launchUrl(Uri.parse(link));
                                if (!opened && context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              'Could not open this link. Please try again.')));
                                }
                              }),
                      ]),
                    ],
                    if (project.screenshots.isEmpty &&
                        project.image.isNotEmpty) ...[
                      const SizedBox(height: 32),
                      ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: SizedBox(
                              height: 420,
                              width: double.infinity,
                              child: ProjectCover(project: project))),
                    ],
                    for (final section in project.sections) ...[
                      const SizedBox(height: 40),
                      Text(section.title,
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 16),
                      for (final point in section.points)
                        Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Padding(
                                      padding: EdgeInsets.only(top: 8),
                                      child: Icon(Icons.circle, size: 6)),
                                  const SizedBox(width: 12),
                                  Expanded(
                                      child: Text(point,
                                          style: const TextStyle(
                                              fontSize: 15, height: 1.8))),
                                ])),
                    ],
                    if (project.screenshots.isNotEmpty) ...[
                      const SizedBox(height: 48),
                      const Text('Inside the app',
                          style: TextStyle(
                              fontSize: 28, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 12),
                      const Text(
                          'App interfaces and existing captures. Demo data is identified in each caption. Select an image to zoom in.',
                          style: TextStyle(fontSize: 15, height: 1.7)),
                      const SizedBox(height: 24),
                      LayoutBuilder(builder: (context, size) {
                        final width = size.maxWidth >= 700
                            ? (size.maxWidth - 24) / 2
                            : size.maxWidth;
                        return Wrap(spacing: 24, runSpacing: 24, children: [
                          for (final screenshot in project.screenshots)
                            SizedBox(
                                width: width,
                                child: _ScreenshotCard(screenshot: screenshot)),
                        ]);
                      }),
                    ],
                    const SizedBox(height: 40),
                    TextButton.icon(
                        onPressed: () => _back(context),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Back to projects')),
                  ])),
        ))),
      );
}

class _ScreenshotCard extends StatelessWidget {
  const _ScreenshotCard({required this.screenshot});
  final ProjectScreenshot screenshot;

  void _showImage(BuildContext context) => showDialog<void>(
      context: context,
      builder: (context) => Dialog(
            backgroundColor: kPrimary,
            insetPadding: const EdgeInsets.all(16),
            child: Column(children: [
              Padding(
                  padding: const EdgeInsets.only(left: 16, right: 8),
                  child: Row(children: [
                    Expanded(child: Text(screenshot.title)),
                    IconButton(
                        tooltip: 'Close screenshot',
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close)),
                  ])),
              Expanded(
                  child: InteractiveViewer(
                      minScale: .5,
                      maxScale: 5,
                      child: Image.asset(screenshot.asset,
                          fit: BoxFit.contain,
                          semanticLabel: screenshot.title))),
              const SizedBox(height: 16),
            ]),
          ));

  @override
  Widget build(BuildContext context) => Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Colors.black12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          InkWell(
              onTap: () => _showImage(context),
              child: Container(
                color: const Color(0xFFEAE2D6),
                padding: const EdgeInsets.all(20),
                child: Column(children: [
                  SizedBox(
                      height: 500,
                      width: double.infinity,
                      child: Image.asset(screenshot.asset,
                          fit: BoxFit.contain,
                          semanticLabel: screenshot.title)),
                  const SizedBox(height: 12),
                  const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.zoom_in, size: 18),
                        SizedBox(width: 8),
                        Text('Enlarge screenshot'),
                      ]),
                ]),
              )),
          Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(screenshot.title,
                        style: const TextStyle(
                            fontSize: 19, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    Text(screenshot.caption,
                        style: const TextStyle(fontSize: 14, height: 1.7)),
                  ])),
        ]),
      );
}

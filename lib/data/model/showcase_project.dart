import 'project_info.dart';

class ShowcaseProject {
  final String title;
  final String image;
  final String shortDescription;
  final String description;
  final String heroTag;
  final ProjectInfo link;
  final ProjectInfo tags;
  final ProjectInfo tech;
  final ProjectInfo author;
  final ProjectInfo platform;
  final bool isTesting;
  final List<ProjectScreenshot> screenshots;
  final List<ProjectSection> sections;

  String get slug => heroTag
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-|-$'), '');
  ShowcaseProject({
    required this.title,
    required this.heroTag,
    required this.image,
    required this.shortDescription,
    required this.description,
    required this.link,
    required this.tags,
    required this.tech,
    required this.author,
    required this.platform,
    this.isTesting = false,
    this.screenshots = const [],
    this.sections = const [],
  });
}

class ProjectScreenshot {
  final String asset;
  final String title;
  final String caption;

  const ProjectScreenshot(
      {required this.asset, required this.title, required this.caption});
}

class ProjectSection {
  final String title;
  final List<String> points;

  const ProjectSection(this.title, this.points);
}

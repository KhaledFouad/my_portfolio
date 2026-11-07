import 'package:flutter/material.dart';
import 'package:khaled_fouad/presentation/views/wrapper.dart';
import 'footer_page.dart';
import 'introduction_page.dart';
import 'showcase_projects_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scrollController = ScrollController();
  final _projectsKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _showProjects() {
    final target = _projectsKey.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(target,
          duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) => Wrapper(
        page: SingleChildScrollView(
          controller: _scrollController,
          child: Column(children: [
            IntroductionPage(onTapSeeMyWorks: _showProjects),
            ShowcaseProjectsPage(key: _projectsKey),
            const FooterPage(),
          ]),
        ),
      );
}

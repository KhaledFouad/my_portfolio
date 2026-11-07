import 'package:flutter/material.dart';
import 'package:khaled_fouad/presentation/views/wrapper.dart';
import 'subviews/project_list_page.dart';

class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) => const Wrapper(
        page: SingleChildScrollView(child: ProjectListPage()),
      );
}

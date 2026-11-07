import 'package:flutter/material.dart';
import 'package:khaled_fouad/data/model/showcase_project.dart';
import 'package:khaled_fouad/presentation/configs/constant_strings.dart';
import 'package:khaled_fouad/presentation/utils/extensions/extensions.dart';
import 'package:khaled_fouad/presentation/views/about/about_view.dart';
import 'package:khaled_fouad/presentation/views/certificates/certificates_view.dart';
// import 'package:khaled_fouad/presentation/views/contact_me/contact_me_view.dart';
import 'package:khaled_fouad/presentation/views/experience/experience_view.dart';
import 'package:khaled_fouad/presentation/views/home/home_page.dart';
import 'package:khaled_fouad/presentation/views/project_details/project_details_view.dart';
import 'package:khaled_fouad/presentation/views/projects/projects_view.dart';

import 'route_transitions.dart';

class RouteGen {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    final path = Uri.tryParse(settings.name ?? '/')?.path ?? '/';
    if (path.startsWith('${Routes.projectDetails}/')) {
      final slug = path.substring(Routes.projectDetails.length + 1);
      for (final project in ksShowcaseProjects) {
        if (project.slug == slug) {
          return _buildRoute(ProjectDetailsView(project: project),
              settings: settings);
        }
      }
      return _buildRoute(const ErrorView(), settings: settings);
    }
    switch (path) {
      case Routes.home:
        return _buildRoute(const HomePage(), settings: settings);
      case Routes.projects:
        return _buildRoute(const ProjectsView(), settings: settings);
      case Routes.projectDetails:
        if (arguments is! ShowcaseProject) {
          return _buildRoute(const ErrorView(), settings: settings);
        }
        return _buildRoute(
          ProjectDetailsView(
            project: arguments,
          ),
          settings: RouteSettings(
            name: '${Routes.projectDetails}/${arguments.slug}',
          ),
        );
      case Routes.experience:
        return _buildRoute(const ExperienceView(), settings: settings);
      case Routes.certificates:
        return _buildRoute(const CertificatesView(), settings: settings);
      case Routes.about:
        return _buildRoute(const AboutView(), settings: settings);
      // case Routes.contact:
      //   return _buildRoute(const ContactMeView(), settings: settings);
      default:
        return _buildRoute(const ErrorView(), settings: settings);
    }
  }

  static PageRouteBuilder _buildRoute(Widget child, {RouteSettings? settings}) {
    return SlideRouteTransition(
      settings: settings,
      enterWidget: child,
    );
  }
}

class Routes {
  static const home = "/";
  static const certificates = "/certificates";
  static const projects = "/projects";
  static const experience = "/experience";
  static const projectDetails = "/project_details";
  static const about = "/about";
  static const contact = "/contact_me";
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error Page'),
      ),
      body: Center(
        child: Text(
          "404 - Page Not Found!",
          style: context.titleLarge,
        ),
      ),
    );
  }
}

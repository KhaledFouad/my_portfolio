import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../configs/configs.dart';

class IntroductionPage extends StatelessWidget {
  const IntroductionPage({super.key, required this.onTapSeeMyWorks});
  final VoidCallback onTapSeeMyWorks;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 140, 24, 72),
            child: LayoutBuilder(builder: (context, constraints) {
              final wide = constraints.maxWidth >= 850;
              final introduction = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('SOFTWARE TESTING',
                      style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF294237))),
                  const SizedBox(height: 24),
                  Text('Khaled Fouad',
                      style: TextStyle(
                          fontSize: wide ? 56 : 40,
                          height: 1.15,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 20),
                  const Text('Software Tester',
                      style:
                          TextStyle(fontSize: 28, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  const Text('Manual, API & Automation',
                      style: TextStyle(fontSize: 17)),
                  const SizedBox(height: 24),
                  Text(ksIntro.trim(),
                      style: const TextStyle(fontSize: 16, height: 1.8)),
                  const SizedBox(height: 28),
                  Wrap(spacing: 12, runSpacing: 12, children: [
                    ElevatedButton.icon(
                        onPressed: onTapSeeMyWorks,
                        icon: const Icon(Icons.arrow_downward, size: 18),
                        label: const Text('See my work')),
                    OutlinedButton.icon(
                        onPressed: () =>
                            launchUrl(Uri(scheme: 'mailto', path: ksWorkEmail)),
                        icon: const Icon(Icons.mail_outline, size: 18),
                        label: const Text('Get in touch')),
                  ]),
                  const SizedBox(height: 16),
                  Wrap(spacing: 16, children: [
                    TextButton(
                        onPressed: () => launchUrl(Uri.parse(ksGithubLink)),
                        child: const Text('GitHub')),
                    TextButton(
                        onPressed: () => launchUrl(Uri.parse(ksLinkedInLink)),
                        child: const Text('LinkedIn')),
                  ]),
                ],
              );
              const workflow = _TestingWorkflow();
              if (wide) {
                return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 3, child: introduction),
                      const SizedBox(width: 64),
                      const Expanded(flex: 2, child: workflow),
                    ]);
              }
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    introduction,
                    const SizedBox(height: 40),
                    workflow,
                  ]);
            }),
          ),
        ),
      );
}

class _TestingWorkflow extends StatelessWidget {
  const _TestingWorkflow();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
            color: kSecondary, borderRadius: BorderRadius.circular(24)),
        child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('HOW I APPROACH QUALITY',
                  style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w600)),
              SizedBox(height: 28),
              _WorkflowStep(Icons.playlist_add_check, 'Design',
                  'Understand requirements and turn workflows into test scenarios.'),
              SizedBox(height: 24),
              _WorkflowStep(Icons.fact_check_outlined, 'Execute',
                  'Check expected behavior, boundaries and failure paths.'),
              SizedBox(height: 24),
              _WorkflowStep(Icons.bug_report_outlined, 'Investigate',
                  'Reproduce defects, explain their impact and verify fixes.'),
            ]),
      );
}

class _WorkflowStep extends StatelessWidget {
  const _WorkflowStep(this.icon, this.title, this.description);
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) =>
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 26, color: const Color(0xFF294237)),
        const SizedBox(width: 16),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 19, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(description, style: const TextStyle(fontSize: 14, height: 1.7)),
        ])),
      ]);
}

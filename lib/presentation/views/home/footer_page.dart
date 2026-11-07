import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../configs/configs.dart';

class FooterPage extends StatelessWidget {
  const FooterPage({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        color: const Color(0xFF1F2923),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
        child: Center(
            child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Let\'s talk software quality.',
                style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: kPrimary)),
            const SizedBox(height: 16),
            const Text('Testing, workflows and the applications behind them.',
                style: TextStyle(fontSize: 15, height: 1.7, color: kSecondary)),
            const SizedBox(height: 24),
            Wrap(spacing: 12, runSpacing: 12, children: [
              TextButton.icon(
                  onPressed: () =>
                      launchUrl(Uri(scheme: 'mailto', path: ksWorkEmail)),
                  icon: const Icon(Icons.mail_outline,
                      color: kSecondary, size: 18),
                  label: const Text(ksWorkEmail,
                      style: TextStyle(color: kPrimary))),
              TextButton(
                  onPressed: () => launchUrl(Uri.parse(ksLinkedInLink)),
                  child: const Text('LinkedIn',
                      style: TextStyle(color: kPrimary))),
              TextButton(
                  onPressed: () => launchUrl(Uri.parse(ksGithubLink)),
                  child:
                      const Text('GitHub', style: TextStyle(color: kPrimary))),
            ]),
            const SizedBox(height: 32),
            const Divider(color: Colors.white24),
            const SizedBox(height: 16),
            const Wrap(spacing: 32, runSpacing: 12, children: [
              Text(ksCC, style: TextStyle(color: kSecondary, fontSize: 12)),
              Text('Built with Flutter',
                  style: TextStyle(color: kSecondary, fontSize: 12)),
              Text('Original design credit: Ye Lwin Oo',
                  style: TextStyle(color: kSecondary, fontSize: 12)),
            ]),
          ]),
        )),
      );
}

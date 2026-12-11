import 'package:atlas_icons/atlas_icons.dart';
import 'package:flutter/material.dart';
import 'package:khaled_fouad/data/model/certificate.dart';
import 'package:khaled_fouad/presentation/configs/configs.dart';
import 'package:khaled_fouad/presentation/utils/extensions/extensions.dart';

class CertificateCard extends StatelessWidget {
  const CertificateCard({
    super.key,
    required this.animation,
    required this.onHover,
    required this.certificate,
  });
  final Certificate certificate;
  final Animation<double> animation;
  final Function(bool) onHover;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => onHover(true),
      onExit: (_) => onHover(false),
      child: AnimatedCertificateImage(
        animation: animation,
        certificate: certificate,
      ),
    );
  }
}

class AnimatedCertificateImage extends AnimatedWidget {
  const AnimatedCertificateImage({
    super.key,
    required this.animation,
    required this.certificate,
  }) : super(listenable: animation);
  final Animation<double> animation;
  final Certificate certificate;

  Animation<double> get curvedAnimation =>
      CurvedAnimation(parent: animation, curve: Curves.easeInOut);

  Animation<double> get opacityAnimation => Tween<double>(
        begin: s1,
        end: 0.2,
      ).animate(curvedAnimation);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showCertificateDialog(context),
      child: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(s14),
          child: Image.asset(
            certificate.image,
            fit: BoxFit.contain,
            semanticLabel: certificate.name,
            filterQuality: FilterQuality.high,
            width: double.maxFinite,
            height: double.maxFinite,
          ),
        ).addOpacity(
          opacity: opacityAnimation.value,
        ),
        IconButton(
          onPressed: () => showCertificateDialog(context),
          icon: const Icon(
            Atlas.arrows_corners_move_thin,
          ),
        )
            .addPadding(
              edgeInsets: context.allPadding(
                p: s8,
              ),
            )
            .addOpacity(
              opacity: 1 - opacityAnimation.value,
            )
            .addAlign(
              alignment: Alignment.topRight,
            ),
        <Widget>[
          Text(
            certificate.name,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
            textAlign: TextAlign.center,
          ),
          verticalSpaceMedium,
        ]
            .addColumn(
              mainAxisSize: MainAxisSize.min,
            )
            .addOpacity(
              opacity: 1 - opacityAnimation.value,
            )
            .addAlign(
              alignment: Alignment.center,
            ),
      ].addStack().addContainer(
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.circular(s14),
            ),
          ),
    );
  }

  void showCertificateDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          insetPadding: const EdgeInsets.all(16),
          title: <Widget>[
            Expanded(
                child: Text(
              certificate.name,
              maxLines: 3,
              style: context.adaptive(
                Theme.of(context).textTheme.bodySmall,
                Theme.of(context).textTheme.bodyLarge,
              ),
            )),
            IconButton(
              tooltip: 'Close',
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              icon: const Icon(Atlas.xmark_circle),
            ),
          ].addRow(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
          ),
          content: SizedBox(
            width: 1000,
            height: MediaQuery.sizeOf(dialogContext).height * 0.65,
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 5,
              child: Image.asset(
                certificate.image,
                fit: BoxFit.contain,
                semanticLabel: certificate.name,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
        );
      },
    );
  }
}

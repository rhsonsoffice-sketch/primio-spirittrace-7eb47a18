import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../theme/theme.dart';
import '../common/fade_slide_in.dart';

class TraceTagline extends StatelessWidget {
  const TraceTagline({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final appColors = Theme.of(context).extension<AppColorsExtension>()!;
    final l10n = context.l10n;

    return FadeSlideIn(
      duration: const Duration(milliseconds: 1100),
      child: Column(
        children: [
          Text(
            l10n.t('homeTraceHeadline'),
            textAlign: TextAlign.center,
            style: text.labelLarge?.copyWith(
              color: appColors.glowSecondary,
              letterSpacing: 2.0,
              shadows: [
                Shadow(
                  color: appColors.glowSecondary
                      .withValues(alpha: AppTheme.opacityHint),
                  blurRadius: AppTheme.spacingMd,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTheme.spacingSm),
          Text(
            l10n.t('homeTraceBody'),
            textAlign: TextAlign.center,
            style: text.bodySmall
                ?.copyWith(color: appColors.subtleText, height: 1.5),
          ),
          const SizedBox(height: AppTheme.spacingSm),
          Text(
            l10n.t('homeNotRadar'),
            textAlign: TextAlign.center,
            style: text.labelSmall?.copyWith(
              color: appColors.subtleText,
              fontStyle: FontStyle.italic,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../theme/theme.dart';

class TraceMemoryPitch extends StatelessWidget {
  const TraceMemoryPitch({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final appColors = Theme.of(context).extension<AppColorsExtension>()!;
    final l10n = context.l10n;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppTheme.spacingSm),
      padding: const EdgeInsets.all(AppTheme.spacingMd),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.spacingMd),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            appColors.glowSecondary.withValues(alpha: AppTheme.opacityFaint),
            colors.surface,
          ],
          stops: const [0.0, 1.0],
        ),
        border: Border.all(
          color: appColors.glowSecondary.withValues(alpha: AppTheme.opacityHint),
          width: AppTheme.borderDefault,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.glowSecondary.withValues(alpha: AppTheme.opacityFaint),
            blurRadius: AppTheme.spacingLg,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.memory, size: AppTheme.iconSm, color: appColors.glow),
              const SizedBox(width: AppTheme.spacingSm),
              Expanded(
                child: Text(
                  l10n.t('memoryPitchTitle'),
                  style: text.labelLarge
                      ?.copyWith(color: colors.onSurface, letterSpacing: 1.2),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingXs),
          Text(
            l10n.t('memoryPitchBody'),
            style: text.bodySmall
                ?.copyWith(color: appColors.subtleText, height: 1.5),
          ),
        ],
      ),
    );
  }
}

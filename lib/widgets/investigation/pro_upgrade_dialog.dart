import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../theme/theme.dart';

/// Returns true when the investigator chooses to look at Spirit Trace Pro.
Future<bool> showProUpgradeDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final text = Theme.of(ctx).textTheme;
      final appColors = Theme.of(ctx).extension<AppColorsExtension>()!;
      final l10n = ctx.l10n;
      return AlertDialog(
        icon: Icon(Icons.memory,
            size: AppTheme.iconLg, color: appColors.glowSecondary),
        title: Text(l10n.t('upsellTitle'), textAlign: TextAlign.center),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.t('memoryPitchTitle'),
                  textAlign: TextAlign.center,
                  style: text.labelLarge
                      ?.copyWith(color: appColors.glowSecondary)),
              const SizedBox(height: AppTheme.spacingSm),
              Text(l10n.t('upsellBody'),
                  textAlign: TextAlign.center,
                  style: text.bodySmall?.copyWith(height: 1.5)),
              const SizedBox(height: AppTheme.spacingSm),
              Text(l10n.t('proLifetimeHeadline'),
                  textAlign: TextAlign.center,
                  style: text.labelSmall?.copyWith(color: appColors.success)),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actionsOverflowDirection: VerticalDirection.up,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.t('upsellContinue')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.t('upsellUpgrade')),
          ),
        ],
      );
    },
  );
  return result ?? false;
}

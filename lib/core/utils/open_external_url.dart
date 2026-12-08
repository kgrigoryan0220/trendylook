import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/gen/app_localizations.dart';

Future<void> openExternalUrl(BuildContext context, String url) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final errorText = AppLocalizations.of(context).linkOpenError;
  try {
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && messenger != null) {
      messenger.showSnackBar(SnackBar(content: Text(errorText)));
    }
  } catch (_) {
    messenger?.showSnackBar(SnackBar(content: Text(errorText)));
  }
}

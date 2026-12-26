import 'package:flutter/widgets.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/search/unified_search_screen.dart';

String walletIntentPrompt(BuildContext context) =>
    switch (context.l10n.localeName) {
      'en' => 'What do you want to do?',
      'pt' => 'O que quer fazer?',
      _ => context.l10n.searchYourWallet,
    };

/// Carry an unrecognised command into ordinary search for editing.
/// An explicit second submit is required to ask Sal.
Future<void> showIntentSearch(BuildContext context, String query) =>
    showKuteSearch(context,
        source: 'home', searchFirst: true, initialQuery: query);

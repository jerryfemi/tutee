import 'package:flutter/material.dart';

/// Stands in for everything that needs the backend, until step 6.2.
void showAccountsNotReady(BuildContext context) =>
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text("Accounts aren't ready yet.")),
      );

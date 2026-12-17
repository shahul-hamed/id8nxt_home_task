import 'package:flutter/material.dart';
import 'app/di/dependencies.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    runApp(await createApplication());
  } catch (_) {
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text(
              'Unable to open Field Notes. Check storage and reopen.',
            ),
          ),
        ),
      ),
    );
  }
}

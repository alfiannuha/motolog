import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/router.dart';
import 'core/sync/sync_on_resume.dart';
import 'features/documents/application/document_reminder_bootstrap.dart';
import 'ui.dart';

const kHomeTab = 0;
const kGarageTab = 1;
const kRidesTab = 2;
const kServiceTab = 3;
const kInsightsTab = 4;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MotoLogApp()));
}

class MotoLogApp extends StatelessWidget {
  const MotoLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentReminderBootstrap(
      child: SyncOnResume(
        child: MaterialApp.router(
          title: 'MotoLog',
          debugShowCheckedModeBanner: false,
          theme: buildMotoLogTheme(Brightness.light),
          darkTheme: buildMotoLogTheme(Brightness.dark),
          themeMode: ThemeMode.system,
          routerConfig: appRouter,
        ),
      ),
    );
  }
}

void pushLocked(BuildContext context) {
  appRouter.go('/pin');
}

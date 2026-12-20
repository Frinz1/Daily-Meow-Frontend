import 'package:flutter/material.dart';

import 'core/router/app_router.dart';
import 'core/theme/daily_meow_theme.dart';

class DailyMeowApp extends StatelessWidget {
  DailyMeowApp({super.key});

  final _router = createDailyMeowRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Daily Meow',
      debugShowCheckedModeBanner: false,
      theme: DailyMeowTheme.dark(),
      routerConfig: _router,
    );
  }
}

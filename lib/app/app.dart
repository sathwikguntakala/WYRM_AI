import 'package:flutter/material.dart';

import '../core/router/app_router.dart';
import '../core/theme/app_theme.dart';

class WyrmAIApp extends StatelessWidget {
  const WyrmAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'WYRM AI',
      theme: AppTheme.darkTheme,
      routerConfig: appRouter,
    );
  }
}

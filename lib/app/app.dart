import 'package:material_ui/material_ui.dart';
import 'package:synentry_app/core/router/router.dart';
import 'package:synentry_app/core/theme/theme.dart';

class SyNentryApp extends StatelessWidget {
  const SyNentryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SyNentry',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}

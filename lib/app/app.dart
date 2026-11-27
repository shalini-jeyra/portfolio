import 'package:flutter/material.dart';
import 'routes.dart';
import 'theme.dart';
import '../data/personal_info.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // SEO — PRD §30. Flutter web writes this into the initial <title>;
      // per-page social preview / meta description still needs to be set
      // in web/index.html since Flutter web doesn't manage <meta> tags.
      title: '${PersonalData.info.name} — ${PersonalData.info.title}',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}

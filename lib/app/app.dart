import 'package:flutter/material.dart';
import 'package:gbn_redactsift/app/theme/app_theme.dart';
import 'package:gbn_redactsift/core/constants/app_constants.dart';
import 'package:gbn_redactsift/features/app_shell/presentation/app_shell.dart';

class GbnRedactSiftApp extends StatelessWidget {
  const GbnRedactSiftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.productName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const AppShell(),
    );
  }
}

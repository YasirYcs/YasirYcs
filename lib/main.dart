import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'src/app_router.dart';
import 'src/theme/theme_service.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  final ThemeService _themeService = ThemeService();

  @override
  void initState() {
    super.initState();
    _themeService.addListener(() => setState(() {}));
  }
  void _handleThemeChange() {
    // We check if the widget is still mounted before calling setState
    if (mounted) {
      setState(() {});
    }
  }
  @override
  void dispose() {
    // 🛑 CRITICAL FIX: The listener MUST be removed when the state is disposed.
    _themeService.removeListener(_handleThemeChange);
    _themeService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = _themeService.isDark ? ThemeService.darkTheme : ThemeService.lightTheme;
    return MaterialApp(
      title: 'MD. YASIR SAMI — Portfolio',
      //theme: theme.copyWith(textTheme: GoogleFonts.poppinsTextTheme(theme.textTheme)),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: AppRouter.home,
    );
  }
}

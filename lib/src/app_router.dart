import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/about_page.dart';
import 'pages/projects_page.dart';

class AppRouter {
  static const home = '/';
  static const about = '/about';
  static const projects = '/projects';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case about:
        return MaterialPageRoute(builder: (_) => const AboutPage());
      case projects:
        return MaterialPageRoute(builder: (_) =>  ProjectsPage());
      default:
        return MaterialPageRoute(builder: (_) => const HomePage());
    }
  }
}

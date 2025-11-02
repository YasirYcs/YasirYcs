import 'package:flutter/material.dart';
import '../components/top_nav.dart';
import '../components/project_card.dart';
import '../components/animated_background.dart';

class ProjectsPage extends StatelessWidget {
  ProjectsPage({Key? key}) : super(key: key);

  final List<Map<String, String>> projects = [
    {
      'title': 'HUH Meal Management',
      'subtitle': 'Mobile app - Flutter \n The Hazrat Uthman (R) Hall Meal Management App 🍽️ simplifies hall life by automating meal bookings, displaying real-time meal statuses, prayer times 🕰️, and hall notices 📢. With user-friendly interfaces for both students and admins, and Firebase integration for real-time updates, this app streamlines hall management for everyone! 🚀',
      'link': 'https://github.com/YasirYcs/Hazrat-Uthman-Hall-Meal-Management-',
      'imagePath': 'assets/images/huh.png',
    },
    {
      'title': 'KlARIS',
      'subtitle': 'Mobile app - Flutter \n An Ai powered doctor assistant app that listento patients symptoms and provide possible diseases and suggestions and prescribtiions.',
      'link': 'https://github.com/YasirYcs/klaris',
      'imagePath': 'assets/images/klaris.png',
    },
    {
      'title': 'Restart',
      'subtitle': 'Fullstack - Flutter + Supabase +Python' ,
      'link': '',
      'imagePath': 'assets/images/project3.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AnimatedMatrixBackground(),
          Column(
            children: [
              const TopNav(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: LayoutBuilder(builder: (context, constraints) {
                    int crossAxisCount = 1;
                    if (constraints.maxWidth > 1200) {
                      crossAxisCount = 3;
                    } else if (constraints.maxWidth > 800) {
                      crossAxisCount = 2;
                    }

                    return GridView.builder(
                      itemCount: projects.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 24,
                        mainAxisSpacing: 24,
                        childAspectRatio: 1.2,
                      ),
                      itemBuilder: (context, index) {
                        final p = projects[index];
                        return ProjectCard(
                          title: p['title']!,
                          subtitle: p['subtitle']!,
                          link: p['link']!,
                          imagePath: p['imagePath'] ?? 'assets/images/project_placeholder.jpg',
                        );
                      },
                    );
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

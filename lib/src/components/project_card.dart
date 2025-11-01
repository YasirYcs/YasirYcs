import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String link;
  final String imagePath;

  const ProjectCard({
    required this.title,
    required this.subtitle,
    required this.link,
    required this.imagePath,
    Key? key,
  }) : super(key: key);

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool showDetails = false;

  void _toggleDetails() {
    setState(() {
      showDetails = !showDetails;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color matrixGreen = Theme.of(context).colorScheme.primary;

    Widget _secondaryButton(String text, VoidCallback onPressed) {
      return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: matrixGreen,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
        child: Text(
          text,
          style: TextStyle(
            shadows: [
              Shadow(
                blurRadius: 8.0,
                color: matrixGreen.withOpacity(0.5),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(widget.imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.45),
            BlendMode.darken,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: matrixGreen.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Card(
        color: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title with glow
              Text(
                widget.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: matrixGreen,
                  shadows: [
                    Shadow(
                      blurRadius: 15,
                      color: matrixGreen.withOpacity(0.7),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Show details if toggled
              if (showDetails)
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      widget.subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.85),
                      ),
                    ),
                  ),
                ),
              if (!showDetails)
                const Spacer(),

              Row(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      if (widget.link.isNotEmpty) {
                        final uri = Uri.parse(widget.link);
                        await launchUrl(uri);
                      }
                    },
                    child: const Text('Open'),
                  ),
                  const SizedBox(width: 12),
                  _secondaryButton(showDetails ? 'Hide Details' : 'Details', _toggleDetails),
                ],
              ),
            ],
          ),
        ),
      ),
    ).animate().flipH(duration: 600.ms);
  }
}

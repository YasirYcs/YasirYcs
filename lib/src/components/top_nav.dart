// TopNav.dart (MODIFIED)
import 'package:flutter/material.dart';
import '../theme/theme_service.dart';

class TopNav extends StatefulWidget {
  const TopNav({Key? key}) : super(key: key);

  @override
  State<TopNav> createState() => _TopNavState();
}

class _TopNavState extends State<TopNav> {
  // Use Provider.of or a getter for ThemeService if it's managed higher up, 
  // but for simplicity, we'll keep the instance as in the original code.
  final ThemeService _ts = ThemeService();

  // Function to create the glowing TextButton
  Widget _navButton(BuildContext context, String text, String route) {
    // Access the primary color (matrixGreen)
    final Color matrixGreen = Theme.of(context).colorScheme.primary;

    return TextButton(
      onPressed: () => Navigator.pushNamed(context, route),
      style: TextButton.styleFrom(
        foregroundColor: matrixGreen, // Text in matrix green
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
      child: Text(
        text,
        style: TextStyle(
          // Digital glow effect on the text
          shadows: [
            Shadow(
              blurRadius: 10.0,
              color: matrixGreen.withOpacity(0.5),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Access the primary color (matrixGreen) for the bottom border
    final Color matrixGreen = Theme.of(context).colorScheme.primary;

    return Container(
      // Add a thin green border at the bottom for separation
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: matrixGreen.withOpacity(0.5), width: 2),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
      child: Row(
        children: [
          // Logo/Name with an enhanced glow
          Text(
            'YASIR-YCS',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: matrixGreen, // Ensure the name is matrix green
              shadows: [
                Shadow(blurRadius: 12.0, color: matrixGreen.withOpacity(0.8)),
              ],
            ),
          ),
          const Spacer(),

          // Navigation Links using the new glowing button style
          _navButton(context, 'Home', '/'),
          _navButton(context, 'Projects', '/projects'),
          _navButton(context, 'About', '/about'),

          const SizedBox(width: 6),

          // Theme Toggle Button
          IconButton(
            tooltip: 'Toggle theme',
            // Set the icon color to matrix green for consistency
            icon: Icon(
              _ts.isDark ? Icons.dark_mode : Icons.light_mode,
              color: matrixGreen,
            ),
            onPressed: () {
              // Note: Using an internal ThemeService instance here might 
              // not correctly trigger a full app rebuild if it's not the 
              // instance registered with the app's state management. 
              // Assuming _ts.toggle() is equivalent to _ts.toggleTheme().
              _ts.toggle();
              // A full app restart (or proper state management usage like Provider) 
              // is typically needed to reflect the theme change across the whole MaterialApp.
              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}
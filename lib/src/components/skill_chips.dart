import 'package:flutter/material.dart';

class SkillChips extends StatefulWidget {
  const SkillChips({Key? key}) : super(key: key);

  static const Map<String, List<String>> skillsByCategory = {
    'Frontend': ['Flutter', 'React', 'HTML/CSS'],
    'Backend': ['Node.js', 'Firebase', 'Supabase'],
    'Others': ['UTEST (App Tester)'],
  };

  @override
  State<SkillChips> createState() => _SkillChipsState();
}

class _SkillChipsState extends State<SkillChips> with TickerProviderStateMixin {
  late final List<AnimationController> _controllers = [];
  late final List<Animation<double>> _animations = [];

  // Stylish futuristic cyan/teal tone that works on both dark & light surfaces
  final Color accentColor = const Color(0xFF00E0A6);

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers for each chip
    SkillChips.skillsByCategory.forEach((_, skills) {
      for (var _ in skills) {
        final controller = AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 500),
        );
        _controllers.add(controller);
        _animations.add(
          CurvedAnimation(parent: controller, curve: Curves.easeOut),
        );
      }
    });

    _staggerAnimations();
  }

  void _staggerAnimations() {
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 120), () {
        if (mounted) _controllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int chipIndex = 0;

    final categories = SkillChips.skillsByCategory.entries.toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive: stack vertically on small screens, row-wise on large ones
        final isWide = constraints.maxWidth > 700;

        return isWide
            ? Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories.map((entry) {
            final category = entry.key;
            final skills = entry.value;

            final chips = skills.map((skill) {
              final index = chipIndex++;
              return FadeTransition(
                opacity: _animations[index],
                child: ScaleTransition(
                  scale: _animations[index]
                      .drive(Tween(begin: 0.85, end: 1.0)),
                  child: _buildChip(skill),
                ),
              );
            }).toList();

            return Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.toUpperCase(),
                      style: TextStyle(
                        color: accentColor,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: chips
                          .map((c) => Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6.0),
                        child: c,
                      ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: categories.map((entry) {
            final category = entry.key;
            final skills = entry.value;

            final chips = skills.map((skill) {
              final index = chipIndex++;
              return FadeTransition(
                opacity: _animations[index],
                child: ScaleTransition(
                  scale: _animations[index]
                      .drive(Tween(begin: 0.85, end: 1.0)),
                  child: _buildChip(skill),
                ),
              );
            }).toList();

            return Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.toUpperCase(),
                    style: TextStyle(
                      color: accentColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: chips
                        .map((c) => Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 6.0),
                      child: c,
                    ))
                        .toList(),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // Clean, minimal futuristic chip style
  Widget _buildChip(String skill) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.25),
            blurRadius: 10.0,
            spreadRadius: 1.0,
          ),
        ],
      ),
      child: Chip(
        label: Text(
          skill,
          style: TextStyle(
            color: accentColor,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: Colors.black.withOpacity(0.8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: accentColor, width: 1.3),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../components/top_nav.dart';
import '../components/animated_background.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  static const aboutLong = '''
I’m a curious developer and tester focused on polished, user-friendly applications.
I work with Flutter for frontend, Node.js, Firebase & Supabase for backend, and I specialize in app testing (UTest).
I enjoy building responsive UI, smooth animations, and reliable systems.
''';

  // Define purple constants for consistency
  static const Color primaryPurple = Color(0xFF673AB7);
  static const Color darkBackgroundText = Color(0xFFE1BEE7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AnimatedMatrixBackground(), // Matrix-style animated background
          Column(
            children: [
              const TopNav(),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: Card(
                      color: Colors.black.withOpacity(0.6),
                      margin: const EdgeInsets.all(24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        // 1. CHANGED BORDER COLOR to primaryPurple
                        side: const BorderSide(color: primaryPurple, width: 1.5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(22),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Left: Photo
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    'assets/images/profile.jpg',
                                    width: 200,
                                    height: 200,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      width: 200,
                                      height: 200,
                                      color: Colors.grey.shade800,
                                      child: const Center(
                                        child: Text(
                                          'PHOTO MISSING',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 24),

                                // Right: About Text
                                Expanded(
                                  child: ScrambleText(
                                    text: aboutLong,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                        height: 1.6,
                                        // 2. CHANGED TEXT COLOR to light purple
                                        color: darkBackgroundText
                                    ),
                                    scrambleDuration: const Duration(seconds: 2),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------
// ScrambleText Widget
// ---------------------------
class ScrambleText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration scrambleDuration;

  const ScrambleText({
    Key? key,
    required this.text,
    this.style,
    this.scrambleDuration = const Duration(seconds: 2),
  }) : super(key: key);

  @override
  State<ScrambleText> createState() => _ScrambleTextState();
}

class _ScrambleTextState extends State<ScrambleText> {
  late String _displayText;
  late Timer _timer;
  final _random = Random();
  final _chars =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#\$%^&*()-_=+<>?/|';

  @override
  void initState() {
    super.initState();
    _displayText = _randomString(widget.text.length);

    int elapsed = 0;
    const tick = Duration(milliseconds: 50);

    _timer = Timer.periodic(tick, (timer) {
      elapsed += tick.inMilliseconds;

      if (elapsed >= widget.scrambleDuration.inMilliseconds) {
        _displayText = widget.text;
        timer.cancel();
      } else {
        _displayText = _randomString(widget.text.length);
      }

      if (mounted) setState(() {});
    });
  }

  String _randomString(int length) =>
      String.fromCharCodes(Iterable.generate(
          length, (_) => _chars.codeUnitAt(_random.nextInt(_chars.length))));

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _displayText,
      style: widget.style,
    );
  }
}
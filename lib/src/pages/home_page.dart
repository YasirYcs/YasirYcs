import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../components/animated_background.dart';
import '../components/top_nav.dart';
import '../components/intro_section.dart';
import '../components/skill_chips.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  static const name = 'MD. YASIR SAMI';
  static const tag = 'CURIOUS';
  static const about =
      'I’m a curious developer and tester focused on polished, user-friendly applications.';

  @override
  Widget build(BuildContext context) {
    const double maxWidth = 1200;

    return Scaffold(
      body: Stack(
        children: [
          const AnimatedMatrixBackground(),
          Column(
            children: [
              const TopNav(),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: maxWidth),
                    child: SingleChildScrollView(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
                      child: LayoutBuilder(builder: (context, constraints) {
                        final isMobile = constraints.maxWidth < 800;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            IntroSection(
                              name: name,
                              tag: tag,
                              about: about,
                              aboutWidget: _ScrambleText(
                                text: about,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: Colors.white70,
                                  height: 1.5,
                                ),
                              ),
                              email: "Yasir.sami.501@gmail.com",
                              phone: "+8801308797971",
                              linkedInUrl: "www.linkedin.com/in/yasirycs",
                            ),
                            const SizedBox(height: 50),
                            Text("TECHNICAL SKILLSET",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                    color: const Color(0xFF00FF00),
                                    letterSpacing: 1.0)),
                            const SizedBox(height: 15),
                            const SkillChips(),
                          ],
                        );
                      }),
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

/// Small widget to scramble text before revealing the original
class _ScrambleText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration scrambleDuration;

  const _ScrambleText({
    required this.text,
    this.style,
    this.scrambleDuration = const Duration(seconds: 3),
    Key? key,
  }) : super(key: key);

  @override
  State<_ScrambleText> createState() => _ScrambleTextState();
}

class _ScrambleTextState extends State<_ScrambleText> {
  late String displayText;
  late Timer _timer;
  final Random _random = Random();
  int _iterations = 0;

  static const _chars =
      'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';

  @override
  void initState() {
    super.initState();
    displayText = List.filled(widget.text.length, ' ').join();
    _startScramble();
  }

  void _startScramble() {
    final totalFrames = 30;
    final frameDuration = widget.scrambleDuration.inMilliseconds ~/ totalFrames;

    _timer = Timer.periodic(Duration(milliseconds: frameDuration), (timer) {
      setState(() {
        displayText = String.fromCharCodes(widget.text.runes.map((rune) {
          if (_iterations / totalFrames > _random.nextDouble()) {
            return rune; // reveal original char
          }
          return _chars.codeUnitAt(_random.nextInt(_chars.length));
        }));
        _iterations++;
      });

      if (_iterations > totalFrames) {
        _timer.cancel();
        setState(() {
          displayText = widget.text;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(displayText, style: widget.style);
  }
}

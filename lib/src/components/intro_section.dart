import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class IntroSection extends StatefulWidget {
  final String name;
  final String tag;
  final String about;
  final String email;
  final String phone;
  final String linkedInUrl;
  final Widget? aboutWidget; // NEW: optional widget for scrambled text

  const IntroSection({
    required this.name,
    required this.tag,
    required this.about,
    required this.email,
    required this.phone,
    required this.linkedInUrl,
    this.aboutWidget,
    Key? key,
  }) : super(key: key);

  @override
  State<IntroSection> createState() => _IntroSectionState();
}

class _IntroSectionState extends State<IntroSection> {
  bool showContact = false;
  final Color introRed = Colors.redAccent.shade400;

  void _toggleContact() {
    setState(() {
      showContact = !showContact;
    });
  }

  Future<void> _launchLinkedIn() async {
    final Uri url = Uri.parse(widget.linkedInUrl.startsWith("http")
        ? widget.linkedInUrl
        : "https://${widget.linkedInUrl}");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open LinkedIn')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextStyle nameStyle = Theme.of(context).textTheme.headlineLarge!.copyWith(
      fontSize: 48,
      fontWeight: FontWeight.bold,
      color: introRed,
      shadows: [
        Shadow(color: introRed.withOpacity(0.6), blurRadius: 12),
        Shadow(color: introRed.withOpacity(0.4), blurRadius: 24),
      ],
    );

    return LayoutBuilder(builder: (context, constraints) {
      final isMobile = constraints.maxWidth < 800;

      final profile = SizedBox(
        width: isMobile ? 160 : 180,
        height: isMobile ? 160 : 180,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: introRed, width: 3),
            boxShadow: [
              BoxShadow(
                color: introRed.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
            image: const DecorationImage(
              image: AssetImage('assets/images/profile.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ).animate().scale(delay: 400.ms, duration: 600.ms),
      );

      final textColumn = Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.tag.toUpperCase(),
                style: TextStyle(
                  color: introRed,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                )),
            const SizedBox(height: 6),
            Text(widget.name, style: nameStyle),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 600),
              child: widget.aboutWidget ??
                  Text(
                    widget.about,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: Colors.white.withOpacity(0.9), height: 1.5),
                  ),
            ),
            const SizedBox(height: 18),
            Row(children: [
              ElevatedButton(
                onPressed: _toggleContact,
                style: ElevatedButton.styleFrom(
                  backgroundColor: introRed,
                  foregroundColor: Colors.white,
                  shadowColor: introRed.withOpacity(0.6),
                  elevation: 5,
                ),
                child: const Text('Contact'),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: _launchLinkedIn,
                style: OutlinedButton.styleFrom(
                  foregroundColor: introRed,
                  side: BorderSide(color: introRed, width: 1.5),
                ),
                child: const Text('LinkedIn'),
              ),
            ]),
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: showContact
                  ? Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email: ${widget.email}',
                        style: TextStyle(color: introRed, fontWeight: FontWeight.bold)),
                    Text('Phone: ${widget.phone}',
                        style: TextStyle(color: introRed, fontWeight: FontWeight.bold)),
                  ],
                ),
              )
                  : const SizedBox.shrink(),
            ),
          ],
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
      );

      if (isMobile) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            profile,
            const SizedBox(height: 20),
            textColumn,
          ],
        );
      } else {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            profile,
            const SizedBox(width: 24),
            textColumn,
          ],
        );
      }
    });
  }
}

/// Scramble Text Widget
class ScrambleText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration scrambleDuration;

  const ScrambleText({
    required this.text,
    this.style,
    this.scrambleDuration = const Duration(seconds: 3),
    Key? key,
  }) : super(key: key);

  @override
  State<ScrambleText> createState() => _ScrambleTextState();
}

class _ScrambleTextState extends State<ScrambleText> {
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

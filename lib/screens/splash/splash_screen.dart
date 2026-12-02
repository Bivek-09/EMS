import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Premium sequential brand-reveal splash for Guras EMS.
///
/// One [AnimationController] drives the whole timeline so stages can never
/// overlap or restart on an ordinary rebuild:
///
///   background -> logo -> Guras EMS (letter by letter) -> EMS -> by ->
///   Rato -> Guras -> complete tagline (both rules included).
///
/// Every visual is either a supplied asset or a text reconstruction of a
/// supplied asset (the tightly-kerned wordmark and subtitle cannot be split
/// into clean per-letter crops). All positions are fractions of the available
/// space, so the composition survives small phones and tablets alike.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.onFinished});

  /// Called once, after the final stage completes. The app uses this to hand
  /// over to the shell instead of guessing with an independent timer.
  final VoidCallback? onFinished;

  static const String backgroundAsset =
      'assets/guras_ems_splash_background.svg';
  static const String logoAsset = 'assets/guras_ems_logo_maroon.png';
  static const String taglineAsset =
      'assets/guras_ems_bottom_tagline_with_lines.svg';

  // Brand colours sampled from the supplied wordmark and subtitle assets.
  static const Color brandMaroon = Color(0xFF841430);

  // Timeline (milliseconds). Keep the order of this block as the spec.
  static const double _backgroundEnd = 320;
  static const double _logoStart = 320;
  static const double _logoEnd = 740;
  static const double _wordmarkStart = 740;
  static const double _letterStep = 75;
  static const double _letterSpan = 220;
  static const double _subtitleStart = 1500;
  static const double _wordStep = 170;
  static const double _wordSpan = 280;
  static const double _taglineStart = 2320;
  static const int _totalMs = 2800;

  static const List<String> _letters = ['G', 'u', 'r', 'a', 's', 'E', 'M', 'S'];
  static const List<String> _words = ['EMS', 'by', 'Rato', 'Guras'];

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _background;
  late final Animation<double> _logo;
  late final List<Animation<double>> _letters;
  late final List<Animation<double>> _words;
  late final Animation<double> _tagline;
  bool _started = false;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: SplashScreen._totalMs),
    );

    _background = _stage(0, SplashScreen._backgroundEnd);
    _logo = _stage(SplashScreen._logoStart, SplashScreen._logoEnd);
    _letters = List.generate(SplashScreen._letters.length, (i) {
      final start = SplashScreen._wordmarkStart + i * SplashScreen._letterStep;
      return _stage(start, start + SplashScreen._letterSpan);
    });
    _words = List.generate(SplashScreen._words.length, (i) {
      final start = SplashScreen._subtitleStart + i * SplashScreen._wordStep;
      return _stage(start, start + SplashScreen._wordSpan);
    });
    _tagline = _stage(
      SplashScreen._taglineStart,
      SplashScreen._totalMs.toDouble(),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) _finish();
    });
  }

  Animation<double> _stage(double startMs, double endMs) {
    return CurvedAnimation(
      parent: _controller,
      curve: Interval(
        (startMs / SplashScreen._totalMs).clamp(0.0, 1.0),
        (endMs / SplashScreen._totalMs).clamp(0.0, 1.0),
        curve: Curves.easeOutCubic,
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    // Reduced motion: show the finished composition at once, then hand over.
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      WidgetsBinding.instance.addPostFrameCallback((_) => _finish());
    } else {
      _controller.forward();
    }
  }

  void _finish() {
    if (_finished) return;
    _finished = true;
    widget.onFinished?.call();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: FadeTransition(
            opacity: _background,
            child: SvgPicture.asset(
              SplashScreen.backgroundAsset,
              key: const ValueKey<String>('splash_background'),
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
              final width = constraints.maxWidth;
              final height = constraints.maxHeight;

              // Same proportions as the approved static composition.
              final brandWidth = (width * 0.832).clamp(0.0, 520.0);
              final logoWidth = brandWidth * (219 / 709);
              final logoHeight = logoWidth * (157 / 181);
              final brandGap = brandWidth * (26 / 709);
              final textWidth = brandWidth * (465 / 709);

              final wordmarkFontSize = textWidth / 5.9;
              final subtitleWidth = textWidth * (364 / 396);
              final subtitleFontSize = subtitleWidth / 11.2;

              final taglineWidth = (width * 0.816).clamp(0.0, 560.0);
              final taglineHeight = taglineWidth * (72 / 446);

              return Stack(
                children: [
                  Positioned(
                    top: height * 0.394 - logoHeight / 2,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          FadeTransition(
                            opacity: _logo,
                            child: ScaleTransition(
                              scale: Tween<double>(
                                begin: 0.92,
                                end: 1,
                              ).animate(_logo),
                              child: Image.asset(
                                SplashScreen.logoAsset,
                                key: const ValueKey<String>('splash_logo'),
                                width: logoWidth,
                                height: logoHeight,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          SizedBox(width: brandGap),
                          SizedBox(
                            width: textWidth,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      for (
                                        var i = 0;
                                        i < SplashScreen._letters.length;
                                        i++
                                      ) ...[
                                        // The supplied wordmark has a clear
                                        // break between "Guras" and "EMS".
                                        if (i == 5)
                                          SizedBox(width: textWidth * 0.03),
                                        _revealedText(
                                          text: SplashScreen._letters[i],
                                          animation: _letters[i],
                                          fontSize: wordmarkFontSize,
                                          fontWeight: FontWeight.w800,
                                          slide: 0.32,
                                          key: ValueKey('wordmark_$i'),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                SizedBox(height: textWidth * 0.045),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      for (
                                        var i = 0;
                                        i < SplashScreen._words.length;
                                        i++
                                      )
                                        Padding(
                                          padding: EdgeInsets.only(
                                            right:
                                                i ==
                                                    SplashScreen._words.length -
                                                        1
                                                ? 0
                                                : subtitleFontSize * 0.32,
                                          ),
                                          child: _revealedText(
                                            text: SplashScreen._words[i],
                                            animation: _words[i],
                                            fontSize: subtitleFontSize,
                                            fontWeight: FontWeight.w600,
                                            slide: 0.4,
                                            key: ValueKey('subtitle_$i'),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: height * 0.115,
                    child: Center(
                      child: FadeTransition(
                        opacity: _tagline,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.14),
                            end: Offset.zero,
                          ).animate(_tagline),
                          child: SvgPicture.asset(
                            SplashScreen.taglineAsset,
                            key: const ValueKey<String>('splash_tagline'),
                            width: taglineWidth,
                            height: taglineHeight,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
      ],
    );
  }

  /// One staged element: opacity plus a small upward drift.
  ///
  /// The element always occupies its final space, so the reveal never causes
  /// a layout jump and later stages cannot be pulled forward.
  static Widget _revealedText({
    required String text,
    required Animation<double> animation,
    required double fontSize,
    required FontWeight fontWeight,
    required double slide,
    required Key key,
  }) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset(0, slide),
          end: Offset.zero,
        ).animate(animation),
        child: Text(
          text,
          key: key,
          style: TextStyle(
            color: SplashScreen.brandMaroon,
            fontSize: fontSize,
            fontWeight: fontWeight,
            fontFamily: 'PlusJakartaSans',
            height: 1,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/theme/theme_controller.dart';

/// Small radar-style live indicator used on the transit and map cards.
class TransportPulseDot extends StatefulWidget {
  const TransportPulseDot({super.key, this.size = 10});

  final double size;

  @override
  State<TransportPulseDot> createState() => _TransportPulseDotState();
}

class _TransportPulseDotState extends State<TransportPulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final outer = Color.lerp(
      palette.feesSecondaryContainer,
      Colors.white,
      0.1,
    )!;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final scale = 1 + (_controller.value * 1.4);
          return Stack(
            children: [
              Center(
                child: Transform.scale(
                  scale: scale,
                  child: Opacity(
                    opacity: (1 - _controller.value) * 0.75,
                    child: Container(
                      width: widget.size,
                      height: widget.size,
                      decoration: BoxDecoration(
                        color: outer,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    color: palette.feesPrimaryInk,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

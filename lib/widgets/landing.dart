import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const purple = Color(0xFF180E30);
const ink = Color(0xFF191C35);
const muted = Color(0xFF62667D);
const blue = Color(0xFF2947CB);
const berry = Color(0xFFAC237F);
const pink = Color(0xFFF89AEE);
const blueGradient = LinearGradient(
  colors: [Color(0xFF4565ED), Color(0xFF2946D0), Color(0xFF253BB3)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);
const berryGradient = LinearGradient(
  colors: [Color(0xFFC33286), Color(0xFFA12A99)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);
const surfaceShadow = [
  BoxShadow(color: Color(0x0C292358), offset: Offset(0, 6), blurRadius: 18),
  BoxShadow(color: Color(0x05292358), offset: Offset(0, 1), blurRadius: 3),
];

class LandingPage extends StatelessWidget {
  const LandingPage({
    super.key,
    required this.designWidth,
    required this.builder,
    this.background,
    this.backButton,
    this.dark = false,
  });

  final double designWidth;
  final Gradient? background;
  final bool dark;
  final Widget? backButton;
  final Widget Function(double scale) builder;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.viewPaddingOf(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: dark ? purple : Colors.white,
        body: DecoratedBox(
          decoration: BoxDecoration(gradient: background),
          child: SafeArea(
            top: false,
            bottom: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final screen = MediaQuery.sizeOf(context);
                final maxScale = screen.width >= 600
                    ? (screen.height / (designWidth * 2.12)).clamp(.9, 1.15)
                    : 1.15;
                final width =
                    math.min(constraints.maxWidth, designWidth * maxScale);
                final scale = width / designWidth;
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: EdgeInsets.only(bottom: padding.bottom + 16),
                      child: Center(
                        child: SizedBox(width: width, child: builder(scale)),
                      ),
                    ),
                    if (backButton != null)
                      Positioned(
                        top: math.max(padding.top, 16 * scale),
                        left: (constraints.maxWidth - width) / 2 + 18 * scale,
                        child: backButton!,
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class PageBackButton extends StatelessWidget {
  const PageBackButton({super.key, this.onPressed, this.color = ink});

  final VoidCallback? onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: surfaceShadow,
      ),
      child: BackButton(
        color: color,
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: const Color(0xEDFFFFFF),
          fixedSize: const Size.square(46),
          side: BorderSide(color: color.withValues(alpha: 0.07)),
          iconSize: 21,
        ),
      ),
    );
  }
}

class LandingButton extends StatelessWidget {
  const LandingButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.height,
    required this.style,
    this.gradient,
    this.color = Colors.transparent,
    this.border,
    this.arrow = false,
    this.radius = 18,
  });

  final String label;
  final VoidCallback onPressed;
  final double height;
  final TextStyle style;
  final Gradient? gradient;
  final Color color;
  final Color? border;
  final bool arrow;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final corners = BorderRadius.circular(radius);
    final tint = gradient?.colors.last;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: corners,
        boxShadow: tint == null
            ? null
            : [
                BoxShadow(
                    color: tint.withValues(alpha: .23),
                    offset: const Offset(0, 9),
                    blurRadius: 22,
                    spreadRadius: -4),
              ],
      ),
      child: Material(
        color: color,
        borderRadius: corners,
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: corners,
            gradient: gradient,
            border: border == null ? null : Border.all(color: border!),
          ),
          child: Semantics(
            button: true,
            child: InkWell(
              onTap: onPressed,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: math.max(height, 48)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                          child: Text(label,
                              textAlign: TextAlign.center, style: style)),
                      if (arrow) ...[
                        const SizedBox(width: 10),
                        Icon(Icons.arrow_forward_rounded,
                            size: 20, color: style.color),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

void showDemo(BuildContext context, String action) {
  FocusScope.of(context).unfocus();
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(
        SnackBar(content: Text('$action is unavailable in this demo.')));
}

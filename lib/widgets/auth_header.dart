import 'package:material_ui/material_ui.dart';

import 'landing.dart';

const sauBackground = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFFFFE6F4), Colors.white],
  stops: [0, .30],
);
const jobBackground = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFFE6ECFF), Colors.white],
  stops: [0, .34],
);

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.scale,
    this.isSau = false,
  });

  final String title;
  final String subtitle;
  final double scale;
  final bool isSau;

  @override
  Widget build(BuildContext context) {
    final accent = isSau ? berry : blue;
    return CustomPaint(
      painter: _HeaderLines(accent),
      child: Column(
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: (isSau ? 86 : 103) * scale),
            child: SafeArea(
              bottom: false,
              minimum: EdgeInsets.only(left: 18 * scale),
              child: Align(
                alignment: Alignment.centerLeft,
                child: PageBackButton(
                  color: isSau ? ink : blue,
                  onPressed: isSau
                      ? null
                      : () => Navigator.popUntil(
                          context, ModalRoute.withName('/b')),
                ),
              ),
            ),
          ),
          Text(title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: isSau ? 'Outfit' : 'Poppins',
                fontSize: 33 * scale,
                height: 1.24,
                letterSpacing: -1.1,
                fontWeight: FontWeight.w700,
                color: ink,
              )),
          SizedBox(height: 10 * scale),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 38 * scale),
            child: Text(subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: isSau ? 'Prompt' : 'Poppins',
                  fontWeight: isSau ? FontWeight.w300 : FontWeight.w400,
                  color: isSau ? const Color(0xFF514059) : muted,
                  fontSize: (isSau ? 14 : 15) * scale,
                  height: 1.55,
                  letterSpacing: 0,
                )),
          ),
        ],
      ),
    );
  }
}

class _HeaderLines extends CustomPainter {
  const _HeaderLines(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = color.withValues(alpha: .12);
    canvas.clipRect(Offset.zero & size);
    canvas.drawCircle(Offset(w * .86, -w * .38), w * .54, paint);
    canvas.drawCircle(Offset(w * .86, -w * .38), w * .59, paint);
    canvas.drawCircle(Offset(-w * .145, w * .17), w * .24, paint);
    paint
      ..style = PaintingStyle.fill
      ..color = color.withValues(alpha: .6);
    canvas.drawCircle(Offset(w * .706, w * .138), w * .009, paint);
    canvas.drawCircle(Offset(w * .402, w * .076), w * .004, paint);
  }

  @override
  bool shouldRepaint(_HeaderLines oldDelegate) => color != oldDelegate.color;
}

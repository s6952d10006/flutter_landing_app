import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

/// The supplied artwork occupies only part of each design export.
class Artwork extends StatelessWidget {
  const Artwork.rocket(this.scale, {super.key})
      : source = 'a01',
        region = const Rect.fromLTWH(45, 100, 300, 317);
  const Artwork.work(double scale, {super.key})
      : scale = scale / 2,
        source = 'b01',
        region = const Rect.fromLTWH(0, 0, 856, 860);

  final String source;
  final Rect region;
  final double scale;

  @override
  Widget build(BuildContext context) {
    final size = source == 'a01' ? const Size(390, 844) : const Size(856, 1852);
    return SizedBox(
      width: region.width * scale,
      height: region.height * scale,
      child: Stack(
        children: [
          Positioned(
            left: -region.left * scale,
            top: -region.top * scale,
            width: size.width * scale,
            height: size.height * scale,
            child: Image.asset('assets/images/${source}_source.png',
                excludeFromSemantics: true),
          ),
        ],
      ),
    );
  }
}

/// Fine orbital lines with a few four-point glints around the illustrations.
class OrbitPainter extends CustomPainter {
  const OrbitPainter(this.color, {this.rings = true});
  final Color color;
  final bool rings;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .9
      ..color = color.withValues(alpha: .26);
    if (rings) {
      canvas.save();
      canvas.translate(w * .5, h * .50);
      canvas.rotate(-math.pi / 6);
      canvas.drawOval(
          Rect.fromCenter(
              center: Offset.zero, width: w * 1.10, height: h * .55),
          stroke);
      canvas.drawOval(
          Rect.fromCenter(
              center: Offset.zero, width: w * 1.26, height: h * .72),
          stroke..color = color.withValues(alpha: .12));
      canvas.restore();
    }
    final glint = Path()
      ..moveTo(0, -1)
      ..quadraticBezierTo(.10, -.12, .85, 0)
      ..quadraticBezierTo(.10, .12, 0, 1)
      ..quadraticBezierTo(-.10, .12, -.85, 0)
      ..quadraticBezierTo(-.10, -.12, 0, -1)
      ..close();
    for (final (x, y, r) in const [
      (.17, .31, 8.0),
      (.80, .20, 10.0),
      (.86, .25, 4.0),
      (.92, .58, 6.0),
      (.12, .77, 4.0)
    ]) {
      canvas.save();
      canvas.translate(w * x, h * y);
      canvas.scale(w / 400 * r);
      canvas.drawPath(glint, Paint()..color = color);
      canvas.restore();
    }
    final dust = Paint()..color = color.withValues(alpha: .62);
    for (final (x, y) in const [
      (.29, .18),
      (.78, .82),
      (.09, .54),
      (.22, .88),
      (.73, .30),
      (.65, .09),
      (.94, .47)
    ]) {
      canvas.drawCircle(Offset(w * x, h * y), 1.6, dust);
    }
  }

  @override
  bool shouldRepaint(OrbitPainter oldDelegate) =>
      color != oldDelegate.color || rings != oldDelegate.rings;
}

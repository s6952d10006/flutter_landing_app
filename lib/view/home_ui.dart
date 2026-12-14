import 'package:material_ui/material_ui.dart';

import '../widgets/artwork.dart';
import '../widgets/landing.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  @override
  Widget build(BuildContext context) {
    return LandingPage(
      designWidth: 401,
      dark: true,
      background: const RadialGradient(
        center: Alignment(0, -.54),
        radius: 1.24,
        colors: [Color(0xFF63326F), Color(0xFF341C51), purple],
        stops: [0, .49, 1],
      ),
      builder: (s) => Column(
        children: [
          SizedBox(height: 32 * s),
          CustomPaint(
            painter: const OrbitPainter(Color(0xFFFFDBAB)),
            child: SizedBox(
              width: double.infinity,
              height: 324 * s,
              child: Center(
                child: Image.asset('assets/images/logo.png',
                    width: 270 * s,
                    height: 246 * s,
                    excludeFromSemantics: true),
              ),
            ),
          ),
          SizedBox(height: 16 * s),
          _Destination(page: 'A', scale: s),
          SizedBox(height: 26 * s),
          _Destination(page: 'B', scale: s),
        ],
      ),
    );
  }
}

class _Destination extends StatelessWidget {
  const _Destination({required this.page, required this.scale});
  final String page;
  final double scale;

  @override
  Widget build(BuildContext context) {
    final first = page == 'A';
    final foreground = first ? const Color.fromARGB(255, 161, 68, 171) : Colors.white;
    final s = scale;
    final radius = BorderRadius.circular(24 * s);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 28 * s),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: const [
            BoxShadow(
                color: Color(0x420F0522), blurRadius: 24, offset: Offset(0, 10))
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: const Color(0x45FFFFFF)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: first
                    ? const [
                        Color(0xFFFFD2E3),
                        Color(0xFFF8A4E6),
                        Color(0xFFEBA1F7)
                      ]
                    : const [
                        Color(0xFF577AFF),
                        Color(0xFF405BDE),
                        Color(0xFF3842BD)
                      ],
              ),
            ),
            child: Semantics(
              button: true,
              child: InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, '/${page.toLowerCase()}'),
                child: Container(
                  constraints: BoxConstraints(minHeight: 98 * s),
                  padding: EdgeInsets.symmetric(
                      horizontal: 24 * s, vertical: 16 * s),
                  child: Row(
                    children: [
                      Icon(
                          first
                              ? Icons.rocket_launch_outlined
                              : Icons.work_outline_rounded,
                          size: 28 * s,
                          color: foreground),
                      SizedBox(width: 16 * s),
                      Expanded(
                        child: Text('Go to $page Page',
                            style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 18 * s,
                                letterSpacing: -.5,
                                fontWeight: FontWeight.w600,
                                color: foreground)),
                      ),
                      CircleAvatar(
                        radius: 19 * s,
                        backgroundColor:
                            Colors.white.withValues(alpha: first ? .48 : .17),
                        child: Icon(Icons.arrow_forward_rounded,
                            size: 21 * s, color: foreground),
                      ),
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

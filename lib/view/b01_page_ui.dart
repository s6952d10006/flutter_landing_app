import 'package:material_ui/material_ui.dart';

import '../widgets/artwork.dart';
import '../widgets/landing.dart';

class B01PageUI extends StatefulWidget {
  const B01PageUI({super.key});

  @override
  State<B01PageUI> createState() => _B01PageUIState();
}

class _B01PageUIState extends State<B01PageUI> {
  @override
  Widget build(BuildContext context) {
    return LandingPage(
      designWidth: 428,
      backButton: const PageBackButton(color: Color.fromARGB(255, 26, 42, 115)),
      background: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color.fromARGB(255, 251, 230, 230), Color.fromARGB(255, 213, 218, 238)],
        stops: [.52, 1],
      ),
      builder: (s) {
        final label = TextStyle(
            color: const Color.fromARGB(255, 228, 228, 228),
            fontWeight: FontWeight.w600,
            fontSize: 18 * s,
            letterSpacing: -.3);
        final title = label.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 37 * s,
            letterSpacing: -1.35,
            height: 1.24,
            color: ink);
        return Column(
          children: [
            CustomPaint(
              foregroundPainter:
                  const OrbitPainter(Color(0xFF829BFA), rings: false),
              child: Artwork.work(s),
            ),
            SizedBox(height: 86 * s),
            Text('Discover Your', textAlign: TextAlign.center, style: title),
            Text('Dream Job here',
                textAlign: TextAlign.center,
                style: title.copyWith(color: const Color.fromARGB(255, 111, 137, 253))),
            SizedBox(height: 23 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 36 * s),
              child: Text(
                'Explore all the existing job roles based on your interest and study major',
                textAlign: TextAlign.center,
                style: TextStyle(
                    letterSpacing: 0,
                    fontSize: 15 * s,
                    height: 1.6,
                    color: const Color.fromARGB(255, 66, 68, 79)),
              ),
            ),
            SizedBox(height: 90 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30 * s),
              child: Row(
                children: [
                  Expanded(
                    child: LandingButton(
                      label: 'Login',
                      height: 62 * s,
                      style: label,
                      arrow: true,
                      gradient: blueGradient,
                      onPressed: () => Navigator.pushNamed(context, '/b/login'),
                    ),
                  ),
                  SizedBox(width: 16 * s),
                  Expanded(
                    child: LandingButton(
                      label: 'Register',
                      height: 62 * s,
                      style: label.copyWith(color: blue),
                      color: Colors.white,
                      border: const Color(0xFFCFD9FC),
                      onPressed: () =>
                          Navigator.pushNamed(context, '/b/register'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

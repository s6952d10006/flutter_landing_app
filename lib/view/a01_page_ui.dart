import 'package:material_ui/material_ui.dart';

import '../widgets/artwork.dart';
import '../widgets/landing.dart';

class A01PageUI extends StatefulWidget {
  const A01PageUI({super.key});

  @override
  State<A01PageUI> createState() => _A01PageUIState();
}

class _A01PageUIState extends State<A01PageUI> {
  @override
  Widget build(BuildContext context) {
    return LandingPage(
      designWidth: 390,
      backButton: const PageBackButton(),
      builder: (s) {
        final label = TextStyle(
          fontFamily: 'Outfit',
          fontSize: 18 * s,
          letterSpacing: -.3,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        );
        final title = label.copyWith(
            fontSize: 31 * s,
            height: 1.15,
            fontWeight: FontWeight.w700,
            letterSpacing: -1,
            color: ink);
        return Column(
          children: [
            Container(
              margin: EdgeInsets.all(10 * s),
              height: 450 * s,
              decoration: BoxDecoration(
                color: pink,
                borderRadius: BorderRadius.vertical(
                    top: Radius.circular(26 * s),
                    bottom: Radius.circular(52 * s)),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Center(
                    child: Transform.translate(
                      offset: Offset(0, 14 * s),
                      child: Artwork.rocket(s),
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFFFE0CC),
                          Color(0x45FFACCA),
                          Color(0x00F89AEE),
                          Color(0xA99E69F6)
                        ],
                        stops: [0, .34, .62, 1],
                      ),
                    ),
                  ),
                  const CustomPaint(painter: OrbitPainter(Colors.white)),
                ],
              ),
            ),
            SizedBox(height: 26 * s),
            Text('Dev Family', style: title, textAlign: TextAlign.center),
            Text('Flutter&Dart by SAU',
                style: title.copyWith(color: const Color.fromARGB(255, 225, 50, 167)),
                textAlign: TextAlign.center),
            SizedBox(height: 18 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30 * s),
              child: Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
                'Diam maecenas mi non sed ut odio. Non, justo, sed facilisi '
                'et. Eget viverra urna, vestibulum egestas faucibus '
                'egestas. Sagittis nam velit volutpat eu nunc.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 13.5 * s,
                    letterSpacing: 0,
                    height: 1.5,
                    color: muted),
              ),
            ),
            SizedBox(height: 43 * s),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20 * s),
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(23),
                border: Border.all(color: const Color(0xFFF2E2EF)),
                color: const Color(0xFFFFF6FB),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 11,
                    child: LandingButton(
                      label: 'Sign in',
                      style: label,
                      gradient: berryGradient,
                      arrow: true,
                      height: 56 * s,
                      onPressed: () => Navigator.pushNamed(context, '/a/login'),
                    ),
                  ),
                  Expanded(
                    flex: 9,
                    child: LandingButton(
                      label: 'Register',
                      height: 56 * s,
                      style: label.copyWith(color: ink),
                      onPressed: () {},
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

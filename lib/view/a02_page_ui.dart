import 'package:material_ui/material_ui.dart';

import '../widgets/auth_fields.dart';
import '../widgets/auth_header.dart';
import '../widgets/landing.dart';

class A02PageUI extends StatefulWidget {
  const A02PageUI({super.key});

  @override
  State<A02PageUI> createState() => _A02PageUIState();
}

class _A02PageUIState extends State<A02PageUI> {
  void _signIn() => showDemo(context, 'Sign-in');

  @override
  Widget build(BuildContext context) {
    return LandingPage(
      designWidth: 390,
      background: sauBackground,
      builder: (s) {
        final link = TextStyle(
            fontFamily: 'Outfit',
            fontSize: 14 * s,
            letterSpacing: 0,
            color: berry,
            fontWeight: FontWeight.w600);
        return Column(
          children: [
            AuthHeader(
              isSau: true,
              scale: s,
              title: 'Welcome to SAU',
              subtitle: 'ยินดีต้อนรับสู่มหาวิทยาลัยเอเชียอาคเนย์',
            ),
            SizedBox(height: 54 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24 * s),
              child: Column(
                children: [
                  AuthField(
                      hint: 'Username , Email & Phone Number',
                      scale: s,
                      isSau: true),
                  SizedBox(height: 16 * s),
                  AuthField(
                      hint: 'Password',
                      password: true,
                      scale: s,
                      isSau: true,
                      onDone: _signIn),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => showDemo(context, 'Password reset'),
                      child: Text('Forgot Password ?', style: link),
                    ),
                  ),
                  SizedBox(height: 14 * s),
                  LandingButton(
                    label: 'Sign in',
                    onPressed: _signIn,
                    height: 59 * s,
                    arrow: true,
                    gradient: berryGradient,
                    style: link.copyWith(color: Colors.white, fontSize: 19 * s),
                  ),
                  SizedBox(height: 39 * s),
                  SocialDivider(scale: s, isSau: true),
                  SizedBox(height: 25 * s),
                  SocialButtons(scale: s, isSau: true),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

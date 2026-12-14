import 'package:material_ui/material_ui.dart';

import 'auth_fields.dart';
import 'auth_header.dart';
import 'landing.dart';

class JobAuth extends StatelessWidget {
  const JobAuth({super.key, required this.register});

  final bool register;

  void _switchPage(BuildContext context) {
    final target = register ? '/b/login' : '/b/register';
    final route = ModalRoute.of(context)!.settings;
    if (route.arguments == target) {
      Navigator.pop(context);
    } else {
      Navigator.pushNamed(context, target, arguments: route.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final action = register ? 'Sign up' : 'Sign in';
    void submit() => showDemo(context, action);
    return LandingPage(
      designWidth: 428,
      background: jobBackground,
      builder: (s) {
        final link = TextStyle(
          fontSize: 14 * s,
          height: 1.5,
          letterSpacing: -.15,
          fontWeight: FontWeight.w600,
          color: blue,
        );
        return Column(
          children: [
            AuthHeader(
              scale: s,
              title: register ? 'Create Account' : 'Login here',
              subtitle: register
                  ? 'Create an account so you can explore all the existing jobs'
                  : 'Welcome back you’ve\nbeen missed!',
            ),
            SizedBox(height: (register ? 46 : 88) * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 31 * s),
              child: Column(
                children: [
                  AuthField(hint: 'Email', scale: s),
                  SizedBox(height: 20 * s),
                  AuthField(
                      hint: 'Password',
                      scale: s,
                      password: true,
                      onDone: register ? null : submit),
                  if (register) ...[
                    SizedBox(height: 20 * s),
                    AuthField(
                        hint: 'Confirm Password',
                        scale: s,
                        password: true,
                        onDone: submit),
                    SizedBox(height: 44 * s),
                  ] else
                    ConstrainedBox(
                      constraints: BoxConstraints(minHeight: 84 * s),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          style: TextButton.styleFrom(padding: EdgeInsets.zero),
                          onPressed: () => showDemo(context, 'Password reset'),
                          child: Text('Forgot your password?', style: link),
                        ),
                      ),
                    ),
                  LandingButton(
                    label: action,
                    gradient: blueGradient,
                    height: 62 * s,
                    arrow: true,
                    style: link.copyWith(color: Colors.white, fontSize: 18 * s),
                    onPressed: submit,
                  ),
                  SizedBox(height: 22 * s),
                  TextButton(
                    onPressed: () => _switchPage(context),
                    child: Text(
                        register
                            ? 'Already have an account'
                            : 'Create new account',
                        textAlign: TextAlign.center,
                        style: link),
                  ),
                  SizedBox(height: 60 * s),
                  SocialDivider(scale: s),
                  SizedBox(height: 24 * s),
                  SocialButtons(scale: s),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

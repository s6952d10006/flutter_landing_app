import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'landing.dart';

class AuthField extends StatefulWidget {
  const AuthField({
    super.key,
    required this.hint,
    required this.scale,
    this.isSau = false,
    this.password = false,
    this.onDone,
  });

  final String hint;
  final double scale;
  final bool isSau;
  final bool password;
  final VoidCallback? onDone;

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool _visible = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    final isSau = widget.isSau;
    final accent = isSau ? berry : blue;
    final password = widget.password;
    final radius = BorderRadius.circular(17 * s);
    final style = TextStyle(
      fontFamily: isSau ? 'Outfit' : 'Poppins',
      fontSize: (isSau ? 14.5 : 15) * s,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
      color: ink,
    );
    final border = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(
          color: isSau ? const Color(0xFFEDE2EC) : const Color(0xFFDFE5F5)),
    );
    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) => setState(() => _focused = focused),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          borderRadius: radius,
          color: _focused
              ? Colors.white
              : isSau
                  ? const Color(0xFFFEFAFD)
                  : const Color(0xFFF8FAFF),
          boxShadow: _focused
              ? [
                  BoxShadow(
                      color: accent.withValues(alpha: .09), spreadRadius: 4)
                ]
              : null,
        ),
        child: TextField(
          obscureText: password && !_visible,
          autocorrect: false,
          enableSuggestions: !password,
          keyboardType: password
              ? TextInputType.visiblePassword
              : isSau
                  ? TextInputType.text
                  : TextInputType.emailAddress,
          textInputAction: widget.onDone == null
              ? TextInputAction.next
              : TextInputAction.done,
          onSubmitted: widget.onDone == null ? null : (_) => widget.onDone!(),
          style: style,
          cursorColor: accent,
          textAlignVertical: TextAlignVertical.center,
          decoration: InputDecoration(
            isDense: true,
            contentPadding:
                EdgeInsets.symmetric(vertical: 19 * s, horizontal: 12 * s),
            prefixIconConstraints: BoxConstraints(minWidth: 50 * s),
            prefixIcon: Icon(
                password
                    ? Icons.lock_outline_rounded
                    : isSau
                        ? Icons.person_outline_rounded
                        : Icons.mail_outline_rounded,
                color: _focused ? accent : muted,
                size: 21 * s),
            suffixIcon: password
                ? IconButton(
                    tooltip: _visible ? 'Hide password' : 'Show password',
                    icon: Icon(
                        _visible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: muted,
                        size: 20 * s),
                    onPressed: () => setState(() => _visible = !_visible),
                  )
                : null,
            hintText: widget.hint,
            hintStyle:
                style.copyWith(color: muted, fontWeight: FontWeight.w400),
            enabledBorder: border,
            focusedBorder: border.copyWith(
                borderSide: BorderSide(color: accent, width: 1.6)),
          ),
        ),
      ),
    );
  }
}

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key, required this.scale, this.isSau = false});

  final double scale;
  final bool isSau;

  @override
  Widget build(BuildContext context) {
    final height = math.max(48.0, (isSau ? 56 : 52) * scale);
    final border = isSau ? const Color(0xFFEFE0EB) : const Color(0xFFE1E6F4);
    final radius = BorderRadius.circular(isSau ? height / 2 : 16 * scale);
    final logoSize = (isSau ? 26 : 22) * scale;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16 * scale,
      runSpacing: 12,
      children: [
        for (final provider in ['Google', 'Facebook', 'Apple'])
          Semantics(
            button: true,
            label: 'Continue with $provider',
            child: DecoratedBox(
              decoration:
                  BoxDecoration(borderRadius: radius, boxShadow: surfaceShadow),
              child: Material(
                shape: RoundedRectangleBorder(
                    borderRadius: radius, side: BorderSide(color: border)),
                clipBehavior: Clip.antiAlias,
                color: Colors.white,
                child: InkWell(
                  onTap: () => showDemo(context, '$provider sign-in'),
                  child: SizedBox(
                    width: isSau ? height : height * 1.32,
                    height: height,
                    child: Center(
                      child: !isSau && provider == 'Facebook'
                          ? Icon(Icons.facebook, color: ink, size: 27 * scale)
                          : Image.asset(
                              'assets/images/${provider.toLowerCase()}_logo.png',
                              width: logoSize,
                              height: logoSize,
                              fit: BoxFit.contain,
                              color: isSau ? null : ink,
                              excludeFromSemantics: true,
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class SocialDivider extends StatelessWidget {
  const SocialDivider({super.key, required this.scale, this.isSau = false});
  final double scale;
  final bool isSau;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
        child: Divider(
      color: isSau ? const Color(0xFFEBDCE8) : const Color(0xFFDFE4F3),
      thickness: 1,
    ));
    return Row(
      children: [
        line,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14 * scale),
          child: Text(isSau ? 'Or Sign up With' : 'Or continue with',
              style: TextStyle(
                  color: muted,
                  fontWeight: FontWeight.w500,
                  fontSize: 13 * scale,
                  fontFamily: isSau ? 'Outfit' : 'Poppins')),
        ),
        line,
      ],
    );
  }
}

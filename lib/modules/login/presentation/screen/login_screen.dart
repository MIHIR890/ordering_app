import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';



import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

const _primary = Color(0xFF0BCEAF);
const _secondary = Color(0xFF0AA8D4);
const _background = Color(0xFFF5F5F5);
const _card = Color(0xFFFFFFFF);
final _cardBorder = Color(0xFF0BCEAF).withOpacity( 0.15);
const _textPrimary = Color(0xFF1A1A2E);
const _textSecondary = Color(0xFF6B7280);
const _textTertiary = Color(0xFF9CA3AF);
const _purple = Color(0xFFA78BFA);
const _purpleDark = Color(0xFF7C3AED);
const _orange = Color(0xFFFB923C);
const _orangeDark = Color(0xFFEA580C);
const _blue = Color(0xFF0AA8D4);
const _blueDark = Color(0xFF0369A1);
const _green = Color(0xFF34D399);
const _greenDark = Color(0xFF059669);
const _gold = Color(0xFFFBBF24);
const _goldDark = Color(0xFFD97706);
const _streakOrange = Color(0xFFFFAA33);
const _red = Color(0xFFF87171);
const _white = Color(0xFFFFFFFF);
const _lightGrey = Color(0xFF808080);
const _darkCard = Color(0xFF182030);

TextStyle _kRegular10 = GoogleFonts.questrial(fontSize: 10, fontWeight: FontWeight.w400);
TextStyle _kRegular11 = GoogleFonts.questrial(fontSize: 11, fontWeight: FontWeight.w400);
TextStyle _kRegular12 = GoogleFonts.questrial(fontSize: 12, fontWeight: FontWeight.w400);
TextStyle _kRegular13 = GoogleFonts.questrial(fontSize: 13, fontWeight: FontWeight.w400);
TextStyle _kRegular14 = GoogleFonts.questrial(fontSize: 14, fontWeight: FontWeight.w400);
TextStyle _kMedium10 = GoogleFonts.questrial(fontSize: 10, fontWeight: FontWeight.w500);
TextStyle _kMedium11 = GoogleFonts.questrial(fontSize: 11, fontWeight: FontWeight.w500);
TextStyle _kMedium12 = GoogleFonts.questrial(fontSize: 12, fontWeight: FontWeight.w500);
TextStyle _kMedium13 = GoogleFonts.questrial(fontSize: 13, fontWeight: FontWeight.w500);
TextStyle _kMedium14 = GoogleFonts.questrial(fontSize: 14, fontWeight: FontWeight.w500);
TextStyle _kMedium16 = GoogleFonts.questrial(fontSize: 16, fontWeight: FontWeight.w500);
TextStyle _kBold10 = GoogleFonts.questrial(fontSize: 10, fontWeight: FontWeight.w700);
TextStyle _kBold12 = GoogleFonts.questrial(fontSize: 12, fontWeight: FontWeight.w700);
TextStyle _kBold13 = GoogleFonts.questrial(fontSize: 13, fontWeight: FontWeight.w700);
TextStyle _kBold14 = GoogleFonts.questrial(fontSize: 14, fontWeight: FontWeight.w700);
TextStyle _kBold15 = GoogleFonts.questrial(fontSize: 15, fontWeight: FontWeight.w700);
TextStyle _kBold17 = GoogleFonts.questrial(fontSize: 17, fontWeight: FontWeight.w700);
TextStyle _kBold18 = GoogleFonts.questrial(fontSize: 18, fontWeight: FontWeight.w700);
TextStyle _kBold20 = GoogleFonts.questrial(fontSize: 20, fontWeight: FontWeight.w700);
TextStyle _kBold22 = GoogleFonts.questrial(fontSize: 22, fontWeight: FontWeight.w700);
TextStyle _kBold24 = GoogleFonts.questrial(fontSize: 24, fontWeight: FontWeight.w700);
TextStyle _kBold32 = GoogleFonts.questrial(fontSize: 32, fontWeight: FontWeight.w700);
TextStyle _kSemiBold10 = GoogleFonts.questrial(fontSize: 10, fontWeight: FontWeight.w600);
TextStyle _kSemiBold11 = GoogleFonts.questrial(fontSize: 11, fontWeight: FontWeight.w600);
TextStyle _kSemiBold12 = GoogleFonts.questrial(fontSize: 12, fontWeight: FontWeight.w600);
TextStyle _kSemiBold13 = GoogleFonts.questrial(fontSize: 13, fontWeight: FontWeight.w600);
TextStyle _kSemiBold14 = GoogleFonts.questrial(fontSize: 14, fontWeight: FontWeight.w600);
TextStyle _kSemiBold15 = GoogleFonts.questrial(fontSize: 15, fontWeight: FontWeight.w600);

class BouncingAnimation extends StatefulWidget {
  const BouncingAnimation({super.key, required this.child, this.onTap});
  final Widget child;
  final VoidCallback? onTap;
  @override
  State<BouncingAnimation> createState() => _BouncingAnimationState();
}

class _BouncingAnimationState extends State<BouncingAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120));
    _anim = Tween(begin: 1.0, end: 0.95).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _ctrl.forward();
  void _onTapUp(_) => _ctrl.reverse();
  void _onTapCancel() => _ctrl.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(scale: _anim, child: widget.child),
    );
  }
}

class AnimatedEntry extends StatefulWidget {
  const AnimatedEntry({super.key, required this.child, this.index = 0});
  final Widget child;
  final int index;
  @override
  State<AnimatedEntry> createState() => _AnimatedEntryState();
}

class _AnimatedEntryState extends State<AnimatedEntry> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );
    Future.delayed(Duration(milliseconds: widget.index * 80), _ctrl.forward);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, this.onPressed, this.icon, this.height = 52});
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;
  @override
  Widget build(BuildContext context) {
    return BouncingAnimation(
      onTap: onPressed,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: _primary,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(color: _primary.withOpacity( 0.35), blurRadius: 16, offset: const Offset(0, 6)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[Icon(icon, size: 20, color: _white), const SizedBox(width: 8)],
            Text(label, style: _kBold15.copyWith(color: _white)),
          ],
        ),
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({super.key, required this.icon, this.onPressed, this.size = 48});
  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  @override
  Widget build(BuildContext context) {
    return BouncingAnimation(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: _card,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 4)),
          ],
        ),
        child: Icon(icon, size: size * 0.45, color: _textPrimary),
      ),
    );
  }
}

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({super.key, required this.label, this.onPressed, this.color});
  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Text(label, style: _kSemiBold13.copyWith(color: color ?? _primary)),
    );
  }
}

class AuthField extends StatefulWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.textInputAction,
    this.validator,
  });
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  late bool _obscure;
  late FocusNode _focusNode;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
    _focusNode = FocusNode();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _validate(String value) {
    if (widget.validator != null) {
      setState(() => _hasError = widget.validator!(value) != null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = _focusNode.hasFocus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: _kSemiBold11.copyWith(color: _textPrimary)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: _card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _hasError ? _red : isFocused ? _primary : _cardBorder,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity( 0.03),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            keyboardType: widget.keyboardType,
            obscureText: _obscure,
            textInputAction: widget.textInputAction,
            onChanged: _validate,
            style: _kRegular14.copyWith(color: _textPrimary),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: _kRegular12.copyWith(color: _textTertiary),
              prefixIcon: Icon(widget.icon, size: 20, color: isFocused ? _primary : _textTertiary),
              suffixIcon: widget.obscureText
                  ? IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure ? Iconsax.lock_1 : Iconsax.lock,
                  size: 20,
                  color: _textTertiary,
                ),
              )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
      ],
    );
  }
}

class OrText extends StatelessWidget {
  const OrText({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: _cardBorder)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('or continue with', style: _kRegular12.copyWith(color: _textTertiary)),
        ),
        Expanded(child: Divider(color: _cardBorder)),
      ],
    );
  }
}

class SocialButton extends StatelessWidget {
  const SocialButton({super.key, required this.label, required this.icon, this.onPressed});
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return BouncingAnimation(
      onTap: onPressed,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: _card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _cardBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: _textSecondary),
            const SizedBox(width: 10),
            Text(label, style: _kMedium13.copyWith(color: _textPrimary)),
          ],
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
      if (state is LoginSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login Success"),
          ),
        );
      }

      if (state is LoginFailure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(state.message),
          ),
        );
      }
    },
    builder: (context, state) {
        return SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                AnimatedEntry(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: _primary,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(Iconsax.health, size: 30, color: _white),
                      ),
                      const SizedBox(height: 24),
                      Text('Welcome back', style: _kBold24.copyWith(color: _textPrimary)),
                      // const SizedBox(height: 8),
                      // Text(
                      //   'Sign in to continue your fitness journey',
                      //   style: _kRegular14.copyWith(color: _textSecondary),
                      // ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                AnimatedEntry(
                  index: 1,
                  child: AuthField(
                    label: 'Email',
                    hint: 'Enter your email',
                    icon: Iconsax.sms,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),
                ),
                const SizedBox(height: 18),
                AnimatedEntry(
                  index: 2,
                  child: AuthField(
                    label: 'Password',
                    hint: 'Enter your password',
                    icon: Iconsax.lock,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                  ),
                ),
                const SizedBox(height: 12),
                AnimatedEntry(
                  index: 3,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: CustomTextButton(
                      label: 'Forgot password?',
                      onPressed: () {},
                      color: _textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                AnimatedEntry(
                  index: 4,
                  child: PrimaryButton(
                    label: 'Sign In',
                    icon: Iconsax.login,
                    onPressed: () {},
                  ),
                ),
                const SizedBox(height: 24),
                AnimatedEntry(
                  index: 5,
                  child: const OrText(),
                ),
                const SizedBox(height: 20),
                AnimatedEntry(
                  index: 6,
                  child: Row(
                    children: [
                      Expanded(
                        child: SocialButton(
                          label: 'Google',
                          icon: Iconsax.global,
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: SocialButton(
                          label: 'Apple',
                          icon: Iconsax.mobile,
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                AnimatedEntry(
                  index: 7,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account? ", style: _kRegular13.copyWith(color: _textTertiary)),
                      CustomTextButton(label: 'Sign Up', onPressed: () {}),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
    },
      ),

    );
  }
}
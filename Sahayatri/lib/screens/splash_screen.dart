import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahayatri/providers/auth_provider.dart';
import 'package:sahayatri/screens/auth/login_screen.dart';
import 'package:sahayatri/widgets/main_layout.dart';
import 'package:sahayatri/screens/onboarding/intro_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Animation controller for 5 seconds
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    // Ease in and out curve
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.forward();

    // Check auth state and navigate accordingly
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    // Check if intro has been seen
    final prefs = await SharedPreferences.getInstance();
    final bool seenIntro = prefs.getBool('seen_intro') ?? false;

    if (!seenIntro) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const IntroScreen()),
      );
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    await authProvider.checkAuthState();

    if (!mounted) return;

    final user = authProvider.user;
    if (user != null) {
      // User is logged in, go to MainLayout (bottom nav container)
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MainLayout()),
      );
    } else {
      // No user logged in, go to login screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ChangeNotifierProvider.value(
      value: Provider.of<AuthProvider>(context, listen: false),
      child: Scaffold(
        body: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              // Scale from 1.0 to 1.5 and back to 1.0 during the animation
              double scale = 1.0 + 0.5 * _animation.value;

              // Slight rotation effect (optional)
              double rotation = 0.02 * (1 - _animation.value);

              return Transform.rotate(
                angle: rotation,
                child: Transform.scale(
                  scale: scale,
                  child: Image.asset(
                    'assets/app_logo.png',
                    height: size.height * 0.3, // 30% of screen height
                    width: size.width * 0.6, // 60% of screen width
                    fit: BoxFit.contain,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

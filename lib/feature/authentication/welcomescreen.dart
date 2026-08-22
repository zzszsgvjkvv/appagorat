import 'package:appagorat/feature/authentication/login.dart';
import 'package:appagorat/feature/authentication/resetpassword.dart';
import 'package:flutter/material.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LinguistMentor - Splash',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4FAFF), // bg-background
        fontFamily: 'WorkSans', // body-md configuration default
      ),
      home: const SplashPage(),
    );
  }
}

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Media query to dynamically check for mobile vs desktop screen sizing
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      body: Stack(
        children: [
          // 1. Geometric Background Radial Gradients
          Positioned.fill(
            child: Container(
              color: const Color(0xFFF4FAFF),
              child: CustomPaint(
                painter: GeometricBackgroundPainter(),
              ),
            ),
          ),

          // 2. Subtle Ambient Blur Shapes
          Positioned(
            top: -MediaQuery.of(context).size.width * 0.1,
            left: -MediaQuery.of(context).size.width * 0.1,
            width: MediaQuery.of(context).size.width * 0.4,
            height: MediaQuery.of(context).size.width * 0.4,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFBAC3FF).withValues(alpha: 0.20), // primary-fixed-dim
              ),
            ),
          ),
          Positioned(
            bottom: -MediaQuery.of(context).size.width * 0.1,
            right: -MediaQuery.of(context).size.width * 0.1,
            width: MediaQuery.of(context).size.width * 0.5,
            height: MediaQuery.of(context).size.width * 0.5,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF8EF4E9).withValues(alpha: 0.20), // secondary-fixed
              ),
            ),
          ),

          // 3. Main Content Center Setup
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(isMobile ? 20.0 : 32.0), // p-container-margin or p-xl
              child: Container(
                constraints: const BoxConstraints(maxWidth: 448), // max-w-md (448px)
                child: Column(
                  // mainAxisAlignment: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo Container
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.0), // rounded-2xl
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF5C6BC0).withValues(alpha: 0.08), // shadow-level-1
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(12.0), // p-sm
                      child: const Center(
                        child: Icon(
                          Icons.language_rounded, // Material Symbols language
                          size: 40, // text-display-lg (40px)
                          color: Color(0xFF4352A5), // text-primary
                        ),
                      ),
                    ),
                    const SizedBox(height: 16), // space-y-md

                    // App Title Branding
                    Text(
                      'LinguistMentor',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: isMobile ? 28 : 32, // headline-lg-mobile vs headline-lg
                        height: isMobile ? 34 / 28 : 40 / 32,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.32,
                        color: const Color(0xFF4352A5), // text-primary
                      ),
                    ),
                    const SizedBox(height: 32), // space-y-xl

                    // Headline Title
                    const Text(
                      'Unlock Your Potential',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 24, // headline-md
                        height: 32 / 24,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF111D23), // text-on-surface
                      ),
                    ),
                    const SizedBox(height: 12), // space-y-sm

                    // Copy Text Description
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Join a global community of learners and educators. Master a new language or share your expertise with the world.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16, // body-md
                          height: 24 / 16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF454651), // text-on-surface-variant
                        ),
                      ),
                    ),
                    const SizedBox(height: 32), // mt-lg / space-y-xl split variation

                    // Action Button 1: Learn
                    SplashActionButton(
                      backgroundColor: const Color(0xFF4352A5), // primary
                      foregroundColor: Colors.white, // on-primary
                      icon: Icons.school_outlined,
                      label: 'I want to Learn',
                      onPressed: () {
Navigator.of(context).push(MaterialPageRoute(builder:(context) => SignUpPage(),));
                      },
                    ),
                    const SizedBox(height: 16), // space-y-md

                    // Action Button 2: Teach (Completed cut off HTML element)
                    SplashActionButton(
                      backgroundColor: const Color(0xFF006A63), // secondary
                      foregroundColor: Colors.white, // on-secondary
                      icon: Icons.assignment_ind_outlined,
                      label: 'I want to Teach',
                      onPressed: () {
                        // Handle Teach flow route navigation
                      },
                    ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder:(context) => PasswordRecoveryPage(),));

                      
                    },
                    child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          'password',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16, // body-md
                            height: 24 / 16,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF454651), // text-on-surface-variant
                          ),
                        ),
                      ),
                  ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Reusable Custom Action Button Widget with Hover & Active Simulation Styling layouts
class SplashActionButton extends StatelessWidget {
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const SplashActionButton({
    super.key,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56, // Py-4 (16px top/bottom padding + font size metrics)
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0), // rounded-xl
          ),
          shadowColor: const Color(0xFF5C6BC0).withValues(alpha: 0.08),
        ).copyWith(
          // Simulating Tailwind's dynamic elevation styling structure
          elevation: WidgetStateProperty.resolveWith<double>((states) {
            if (states.contains(WidgetState.pressed)) return 0;
            return 4; // shadow-level-1 default elevation layer
          }),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 12), // space-x-sm
            Text(
              label,
              style: const TextStyle(
                fontSize: 14, // text-label-md
                height: 20 / 14,
                letterSpacing: 0.7,
                fontWeight: FontWeight.w600, // font-label-md
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Background Custom Painter for managing Tailwind's radial gradient setups safely
class GeometricBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0xFFE9F6FD), const Color(0xFFE9F6FD).withValues(alpha: 0)],
        radius: 0.4,
      ).createShader(Rect.fromCircle(
        center: Offset(size.width * 0.1, size.height * 0.2),
        radius: size.width * 0.4,
      ));

    final paint2 = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0xFFDDEAF2), const Color(0xFFDDEAF2).withValues(alpha: 0)],
        radius: 0.4,
      ).createShader(Rect.fromCircle(
        center: Offset(size.width * 0.9, size.height * 0.8),
        radius: size.width * 0.4,
      ));

    canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.2), size.width * 0.4, paint1);
    canvas.drawCircle(Offset(size.width * 0.9, size.height * 0.8), size.width * 0.4, paint2);
  }

  @override
bool shouldRepaint(covariant CustomPainter oldDelegate) => false;}



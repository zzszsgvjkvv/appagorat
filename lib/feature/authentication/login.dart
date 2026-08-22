import 'package:flutter/material.dart';


class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _agreeToTerms = false;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Scaffold(
      body: isDesktop
          ? Row(
              children: [
                _buildLeftPanel(context, true),
                Expanded(child: _buildRightPanel()),
              ],
            )
          : SingleChildScrollView(
              child: Column(
                children: [_buildLeftPanel(context, false), _buildRightPanel()],
              ),
            ),
    );
  }

  // Left/Top Section: Visual Anchor
  Widget _buildLeftPanel(BuildContext context, bool isDesktop) {
    final double panelHeight = isDesktop ? double.infinity : 320;
    final double padding = isDesktop ? 32.0 : 20.0;

    return Container(
      width: isDesktop
          ? MediaQuery.of(context).size.width * 0.45
          : double.infinity,
      height: panelHeight,
      color: const Color(0xFF5C6BC0),
      padding: EdgeInsets.all(padding),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.10,
              child: CustomPaint(painter: DotPatternPainter()),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Text(
                    'LinguistMentor',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: isDesktop ? 32 : 28,
                      height: isDesktop ? 40 / 32 : 34 / 28,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFF8F6FF),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Join a community of language learners and dedicated mentors. Start your journey today.',
                    style: TextStyle(
                      fontSize: 18,
                      height: 28 / 18,
                      fontWeight: FontWeight.w400,
                      // color: Colors.white94,
                    ),
                  ),
                ],
              ),
              if (isDesktop)
                Container(
                  // maxWidth: 384,
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD7E4EC).withValues(alpha: 0.20),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '"The personalized mentorship transformed how I learn Spanish. It feels less like a class and more like a conversation with a friend."',
                        style: TextStyle(
                          fontSize: 16,
                          height: 24 / 16,
                          fontStyle: FontStyle.italic,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(9999),
                            child: Image.network(
                              'https://googleusercontent.com',
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Fixed: Removed invalid 'const' keyword prefixing this column
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Elena R.',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Fluent in 6 months',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Right/Bottom Section: Form Content
  Widget _buildRightPanel() {
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Container(
      color: const Color(0xFFF4FAFF),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 48.0 : 20.0,
        vertical: 32.0,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Create an Account',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 24,
                    height: 32 / 24,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111D23),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Get started by creating your account below.',
                  style: TextStyle(fontSize: 14, color: Color(0xFF454651)),
                ),
                const SizedBox(height: 24),

                _buildFieldLabel('Full Name'),
                _buildTextField(
                  hintText: 'John Doe',
                  icon: Icons.person_outline_rounded,
                ),
                const SizedBox(height: 16),

                _buildFieldLabel('Email Address'),
                _buildTextField(
                  hintText: 'you@example.com',
                  icon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),

                _buildFieldLabel('Password'),
                _buildTextField(
                  hintText: '••••••••',
                  icon: Icons.lock_outline_rounded,
                  obscureText: _obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: const Color(0xFF454651),
                    ),
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: _agreeToTerms,
                        activeColor: const Color(0xFF4352A5),
                        onChanged: (val) =>
                            setState(() => _agreeToTerms = val ?? false),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'I agree to the Terms of Service and Privacy Policy',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF454651),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4352A5),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Submit validation handler
                      }
                    },
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account? ",
                        style: TextStyle(color: Color(0xFF454651)),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            color: Color(0xFF4352A5),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF111D23),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xFF767683), fontSize: 15),
        prefixIcon: Icon(icon, color: const Color(0xFF454651), size: 20),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFC6C5D3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF4352A5), width: 1.5),
        ),
      ),
    );
  }
}

class DotPatternPainter extends CustomPainter {
  @override
  paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    const double spacing = 32.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.0, paint);
      }
    }
  }

  @override
  shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

import 'package:flutter/material.dart';



class PasswordRecoveryPage extends StatefulWidget {
  const PasswordRecoveryPage({super.key});

  @override
  State<PasswordRecoveryPage> createState() => _PasswordRecoveryPageState();
}

class _PasswordRecoveryPageState extends State<PasswordRecoveryPage> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Decorative background elements (-z-10 blur circles)
          Positioned(
            top: -160,
            right: -160,
            width: 384,
            height: 384,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF5C6BC0).withValues(alpha: 0.10), // primary-container
              ),
            ),
          ),
          Positioned(
            bottom: -160,
            left: -160,
            width: 384,
            height: 384,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF8BF1E6).withValues(alpha: 0.20), // secondary-container
              ),
            ),
          ),

          // 2. Main Card Alignment (flex items-center justify-center)
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0), // px-container-margin
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 440), // max-w-[440px]
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.0), // rounded-[16px]
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF5C6BC0).withValues(alpha: 0.08), // shadow colors
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias, // overflow-hidden
                child: Stack(
                  children: [
                    // Subtle top border accent line (Where your HTML cut off)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: 4,
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF4352a5), Color(0xFF006a63)], // primary to secondary
                          ),
                        ),
                      ),
                    ),

                    // Card Content Container
                    Padding(
                      padding: const EdgeInsets.all(32.0), // p-xl (32px)
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 12), // Space for top accent bar
                            
                            // Title (headline-lg / Plus Jakarta Sans)
                            const Text(
                              'Password Recovery',
                              style: TextStyle(
                                fontFamily: 'PlusJakartaSans',
                                fontSize: 32, // headline-lg
                                height: 40 / 32,
                                letterSpacing: -0.32,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111D23), // text-on-background
                              ),
                            ),
                            const SizedBox(height: 12), // spacing.sm (12px)
                            
                            // Subtitle Description (body-md)
                            const Text(
                              'Enter your email address below and we\'ll send you a link to reset your password.',
                              style: TextStyle(
                                fontSize: 16,
                                height: 24 / 16,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF454651), // on-surface-variant
                              ),
                            ),
                            const SizedBox(height: 24), // spacing.lg (24px)

                            // Input Field Label
                            const Text(
                              'Email Address',
                              style: TextStyle(
                                fontSize: 14,
                                height: 20 / 14,
                                letterSpacing: 0.7,
                                fontWeight: FontWeight.w600, // label-md
                                color: Color(0xFF111D23),
                              ),
                            ),
                            const SizedBox(height: 8),

                            // Styled Input Text Field
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: 'name@example.com',
                                hintStyle: const TextStyle(color: Color(0xFF767683)),
                                prefixIcon: const Icon(
                                  Icons.mail_outline_rounded, // Material Symbols Outlined
                                  color: Color(0xFF454651),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, 
                                  vertical: 16,
                                ),
                                filled: true,
                                fillColor: const Color(0xFFF4FAFF),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(color: Color(0xFFC6C5D3)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(color: Color(0xFFC6C5D3)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(color: Color(0xFF4352A5), width: 2),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty || !value.contains('@')) {
                                  return 'Please enter a valid email address';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 24),

                            // Primary Action Button (primary color)
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF4352A5), // primary
                                  foregroundColor: Colors.white, // on-primary
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  elevation: 0,
                                ),
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    // Handle password recovery processing logic here
                                  }
                                },
                                child: const Text(
                                  'Send Recovery Link',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Back to Login Button Text Links
                            Center(
                              child: TextButton.icon(
style: TextButton.styleFrom(foregroundColor: const Color(0xFF006A63), ),onPressed: () {Navigator.pop(context);},icon: const Icon(Icons.arrow_back_rounded, size: 18),label: const Text('Back to sign in',style: TextStyle(fontWeight: FontWeight.w600),),),),],),),),],),),),),],),);}}
import 'package:aestive/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController codeController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    const primary = Color(0xFF19305B);
    const light = Color(0xFFEFF5FF);

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 50,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF19305B)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: size.height * 0.16),

                  Text(
                    "Forget Password?",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: size.width * 0.085,
                      fontWeight: FontWeight.w700,
                      color: primary,
                    ),
                  ),

                  SizedBox(height: size.height * 0.06),

                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.06),
                    padding: EdgeInsets.all(size.width * 0.05),
                    decoration: const BoxDecoration(
                      color: light,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(26),
                        topRight: Radius.circular(4),
                        bottomLeft: Radius.circular(4),
                        bottomRight: Radius.circular(26),
                      ),
                    ),
                    child: Column(
                      children: [
                        /// EMAIL FIELD
                        _inputField(
                          controller: emailController,
                          label: "Email",
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                        ),

                        SizedBox(height: size.height * 0.03),

                        _inputField(
                          controller: codeController,
                          label: "Code",
                          icon: Icons.lock_outline,
                          keyboardType: TextInputType.number,
                        ),

                        SizedBox(height: size.height * 0.02),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Don’t receive code? ",
                              style: GoogleFonts.poppins(
                                fontSize: size.width * 0.04,
                                color: primary,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Code resent successfully"),
                                  ),
                                );
                              },
                              child: Text(
                                "resend?",
                                style: GoogleFonts.poppins(
                                  fontSize: size.width * 0.04,
                                  fontWeight: FontWeight.w600,
                                  color: primary,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: size.height * 0.04),

                        GestureDetector(
                          onTap: () {
                            if (emailController.text.trim().isEmpty ||
                                codeController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Please fill all required fields",
                                  ),
                                ),
                              );
                              return;
                            }

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Verification Successful"),
                              ),
                            );
                          },
                          child: Container(
                            width: size.width * 0.58,
                            height: size.height * 0.08,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0xFF19305B),
                                  Color(0xFF19305B),
                                  Colors.white,
                                ],
                                stops: [0.0, 0.73, 1.0],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Confirm",
                                style: GoogleFonts.poppins(
                                  fontSize: size.width * 0.065,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: size.height * 0.08),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required TextInputType keyboardType,
  }) {
    const primary = Color(0xFF19305B);

    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      cursorColor: primary,
      style: GoogleFonts.poppins(
        fontSize: 20,
        color: primary,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: primary,
        ),
        floatingLabelStyle: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: primary,
        ),
        suffixIcon: Icon(icon, color: primary, size: 28),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: primary, width: 2.5),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: primary, width: 3),
        ),
      ),
    );
  }
}

import 'package:aestive/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;

    const primary = Color(0xFF19305B);
    const fieldColor = Color(0xFFEFF5FF);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.08),
            child: Column(
              children: [
                SizedBox(height: size.height * 0.06),

                Text(
                  "Sign up",
                  style: GoogleFonts.dmSerifDisplay(
                    fontSize: 64,
                    color: primary,
                  ),
                ),

                SizedBox(height: size.height * 0.05),

                _buildField("Name", nameController),
                _buildField("Username", usernameController),
                _buildField("Email", emailController),
                _buildField("Password", passwordController, isPassword: true),
                _buildField(
                  "Confirm password",
                  confirmController,
                  isPassword: true,
                ),

                SizedBox(height: size.height * 0.05),

                Container(
                  width: width * 0.6,
                  height: 66,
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
                      "Sign up",
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: size.height * 0.05),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account ? ",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Login",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: primary,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller, {
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: GoogleFonts.poppins(
          fontSize: 18,
          color: const Color(0xFF19305B),
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFEFF5FF),

          /// Floating label
          labelText: label,
          floatingLabelBehavior: FloatingLabelBehavior.auto,

          labelStyle: GoogleFonts.poppins(
            fontSize: 22,
            color: const Color(0xFF19305B),
          ),

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 22,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Color(0xFF19305B)),
          ),
        ),
      ),
    );
  }
}

import 'package:aestive/screens/settings.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int currentIndex = 3;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    const primary = Color(0xFF19305B);

    return Scaffold(
      backgroundColor: primary,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Image.asset(
                          "assets/post8.jpg",
                          width: double.infinity,
                          height: size.height * 0.30,
                          fit: BoxFit.cover,
                        ),

                        /// MENU ICON
                        Positioned(
                          right: 16,
                          top: 16,
                          child: Icon(
                            Icons.more_vert,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),

                        Positioned(
                          bottom: -70,
                          left: size.width / 2 - 73,
                          child: Container(
                            width: 147,
                            height: 147,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.white,
                                  Colors.white,
                                  Color(0xFF19305B),
                                  Color(0xFF19305B),
                                  Color(0xFF19305B),
                                  Colors.white,
                                ],
                              ),
                            ),
                            child: Center(
                              child: Container(
                                width: 132,
                                height: 132,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: const DecorationImage(
                                    image: AssetImage("assets/post9.jpg"),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 80),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        width: double.infinity, // 👈 IMPORTANT FIX
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            /// CENTER TEXT
                            Text(
                              "@sarahcreates",
                              style: GoogleFonts.poppins(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),

                            Positioned(
                              right: 0,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const SettingsScreen(),
                                    ),
                                  );
                                },
                                child: const Icon(
                                  Icons.more_vert,
                                  color: Colors.white,
                                  size: 26,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// BIO
                    Text(
                      "capture every moment",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _statItem("25", "Posts"),
                        _statItem("1.2k", "Followers"),
                        _statItem("18", "Following"),
                      ],
                    ),

                    const SizedBox(height: 25),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 6,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                        itemBuilder: (context, index) {
                          return ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(index < 3 ? 24 : 0),
                              topRight: Radius.circular(index < 3 ? 24 : 0),
                              bottomLeft: Radius.circular(index >= 3 ? 24 : 0),
                              bottomRight: Radius.circular(index >= 3 ? 24 : 0),
                            ),
                            child: Image.asset(
                              "assets/post${index + 1}.jpg",
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: GoogleFonts.abhayaLibre(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
        ),
      ],
    );
  }
}

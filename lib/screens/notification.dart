import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF19305B);

    return Scaffold(
      backgroundColor: primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "Notifications",
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 36,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),

              const SizedBox(height: 30),

              Expanded(
                child: ListView(
                  children: const [
                    _notificationTile(
                      name: "sarah.creates",
                      text: "liked your post",
                      time: "2m ago",
                      image: "assets/post8.jpg",
                    ),
                    _notificationTile(
                      name: "",
                      text: "You earned badge from a like!",
                      time: "5m ago",
                      image: "",
                      isBadge: true,
                    ),
                    _notificationTile(
                      name: "alex.photo",
                      text: "liked your post",
                      time: "12m ago",
                      image: "assets/post3.jpg",
                    ),
                    _notificationTile(
                      name: "mia.world",
                      text: "liked your post",
                      time: "1h ago",
                      image: "assets/post5.jpg",
                    ),
                    _notificationTile(
                      name: "",
                      text: "You earned badge today from 15 likes",
                      time: "3h ago",
                      image: "",
                      isBadge: true,
                    ),
                    _notificationTile(
                      name: "chef.julian",
                      text: "liked your post",
                      time: "5h ago",
                      image: "assets/post6.jpg",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _notificationTile extends StatelessWidget {
  final String name;
  final String text;
  final String time;
  final String image;
  final bool isBadge;

  const _notificationTile({
    required this.name,
    required this.text,
    required this.time,
    required this.image,
    this.isBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF19305B);

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 85,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF1),
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: primary, width: 2),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isBadge ? Colors.blueGrey.shade100 : null,
              image: isBadge
                  ? null
                  : DecorationImage(
                      image: AssetImage(image),
                      fit: BoxFit.cover,
                    ),
            ),
            child: isBadge ? const Icon(Icons.attach_money, size: 18) : null,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      if (name.isNotEmpty)
                        TextSpan(
                          text: "$name ",
                          style: GoogleFonts.dmSerifDisplay(
                            fontSize: 20,
                            color: primary,
                          ),
                        ),
                      TextSpan(
                        text: text,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  time,
                  style: GoogleFonts.poppins(fontSize: 14, color: primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

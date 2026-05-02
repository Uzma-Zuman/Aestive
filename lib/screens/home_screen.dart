import 'package:aestive/screens/notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeGalleryScreen extends StatefulWidget {
  const HomeGalleryScreen({super.key});

  @override
  State<HomeGalleryScreen> createState() => _HomeGalleryScreenState();
}

class _HomeGalleryScreenState extends State<HomeGalleryScreen> {
  int selectedIndex = 0;
  int currentBottomIndex = 0;

  final List<String> categories = ["All", "Photography", "Art", "Design"];

  final List<Map<String, dynamic>> posts = [
    {
      "image": "assets/post1.jpg",
      "user": "sara.pic",
      "avatar": "assets/post8.jpg",
      "height": 235.0,
    },
    {
      "image": "assets/post2.jpg",
      "user": "photo.1",
      "avatar": "assets/post4.jpg",
      "height": 170.0,
    },
    {
      "image": "assets/post3.jpg",
      "user": "design",
      "avatar": "assets/post7.jpg",
      "height": 205.0,
    },
    {
      "image": "assets/post4.jpg",
      "user": "artist",
      "avatar": "assets/post8.jpg",
      "height": 150.0,
    },
    {
      "image": "assets/post5.jpg",
      "user": "art.12",
      "avatar": "assets/post1.jpg",
      "height": 210.0,
    },
    {
      "image": "assets/post6.jpg",
      "user": "captures",
      "avatar": "assets/post4.jpg",
      "height": 160.0,
    },
    {
      "image": "assets/post7.jpg",
      "user": "city.art",
      "avatar": "assets/post2.jpg",
      "height": 140.0,
    },
    {
      "image": "assets/post8.jpg",
      "user": "teddy",
      "avatar": "assets/post9.jpg",
      "height": 120.0,
    },
    {
      "image": "assets/post9.jpg",
      "user": "coffee.art",
      "avatar": "assets/post3.jpg",
      "height": 165.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    const primary = Color(0xFF19305B);
    const dividerColor = Color(0xFFDBCAAD);

    return Scaffold(
      backgroundColor: primary,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.06,
                vertical: size.height * 0.015,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 30),
                  Text(
                    'Aestive',
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: size.width * 0.11,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotificationsScreen(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.favorite,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 50,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 18),
                itemBuilder: (context, index) {
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () => setState(() => selectedIndex = index),
                    child: isSelected
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(91),
                            ),
                            child: Center(
                              child: Text(
                                categories[index],
                                style: GoogleFonts.poppins(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                  color: primary,
                                ),
                              ),
                            ),
                          )
                        : Center(
                            child: Text(
                              categories[index],
                              style: GoogleFonts.poppins(
                                fontSize: 22,
                                color: Colors.white,
                              ),
                            ),
                          ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),
            const Divider(color: dividerColor, thickness: 1, height: 1),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: MasonryGridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 18,
                  crossAxisSpacing: 12,
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: post["height"],
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            image: DecorationImage(
                              image: AssetImage(post["image"]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundImage: AssetImage(post["avatar"]),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                post["user"],
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPinterestCard(Map<String, dynamic> post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: post['height'],
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              image: DecorationImage(
                image: AssetImage(post['image']),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundImage: AssetImage(post['avatar']),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  post['user'],
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

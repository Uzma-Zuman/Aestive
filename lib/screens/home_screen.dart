import 'package:aestive/screens/notification.dart';
import 'package:aestive/services/post_functions.dart'; // ✅ ADD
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

  List<dynamic> apiPosts = [];
  bool isLoading = true;

  // ✅ ADD INIT
  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  // ✅ FETCH FUNCTION
  Future<void> fetchPosts() async {
    try {
      final data = await PostFunctions.loadPosts();
      setState(() {
        apiPosts = data;
        isLoading = false;
      });
    } catch (e) {
      print("ERROR: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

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
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : MasonryGridView.count(
                        crossAxisCount: 3,
                        mainAxisSpacing: 18,
                        crossAxisSpacing: 12,
                        itemCount: apiPosts.length, // ✅ CHANGE
                        itemBuilder: (context, index) {
                          final post = apiPosts[index];

                          return Card(
                            color: Colors.transparent,
                            elevation: 0,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                /// IMAGE
                                Container(
                                  height: 160,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(24),
                                    image: DecorationImage(
                                      image:
                                          post["image"] != null &&
                                              post["image"] != ""
                                          ? NetworkImage(post["image"])
                                          : const AssetImage(
                                                  "assets/placeholder.png",
                                                )
                                                as ImageProvider,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                /// USER NAME
                                /// USER NAME + 3 DOT MENU
                                Row(
                                  children: [
                                    const CircleAvatar(
                                      radius: 16,
                                      backgroundImage: AssetImage(
                                        "assets/avatar.png",
                                      ),
                                    ),

                                    const SizedBox(width: 6),

                                    Expanded(
                                      child: Text(
                                        post["name"] ?? "",
                                        maxLines: 1,
                                        softWrap: false,
                                        overflow: TextOverflow.visible,
                                        style: GoogleFonts.poppins(
                                          fontSize: 9,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),

                                    PopupMenuButton<String>(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      color: Colors.white,
                                      iconSize: 18,
                                      icon: const Icon(
                                        Icons.more_vert,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                      onSelected: (value) async {
                                        /// DELETE
                                        if (value == "delete") {
                                          await PostFunctions.deletePost(
                                            post["id"],
                                          );

                                          fetchPosts();
                                        }

                                        /// UPDATE
                                        if (value == "update") {
                                          showUpdateDialog(post);
                                        }
                                      },
                                      itemBuilder: (context) => [
                                        const PopupMenuItem(
                                          value: "update",
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.edit,
                                                color: Colors.black,
                                              ),
                                              SizedBox(width: 10),
                                              Text("Update"),
                                            ],
                                          ),
                                        ),

                                        const PopupMenuItem(
                                          value: "delete",
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.delete,
                                                color: Colors.red,
                                              ),
                                              SizedBox(width: 10),
                                              Text("Delete"),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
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

  void showUpdateDialog(dynamic post) {
    TextEditingController controller = TextEditingController(
      text: post["name"],
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Update Post"),

          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: "Enter new caption"),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () async {
                await PostFunctions.updatePost(
                  post["id"],
                  controller.text,
                  post["image"] ?? "",
                );
                Navigator.pop(context);

                fetchPosts(); // refresh
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }
}

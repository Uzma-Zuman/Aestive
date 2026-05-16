import 'dart:io';
import 'package:aestive/services/api_services.dart';
import 'package:aestive/services/post_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // ✅ ADD
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  XFile? selectedImage;
  final TextEditingController captionController = TextEditingController();

  int currentIndex = 1;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        selectedImage = picked;
      });
    }
  }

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
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
                  child: Column(
                    children: [
                      SizedBox(height: size.height * 0.02),

                      Text(
                        "Create Post",
                        style: GoogleFonts.dmSerifDisplay(
                          fontSize: size.width * 0.12,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: size.height * 0.04),

                      Container(
                        width: double.infinity,
                        height: size.height * 0.30,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(33),
                          border: Border.all(color: Colors.white, width: 1),
                        ),
                        child: InkWell(
                          onTap: pickImage,
                          child: selectedImage == null
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 60,
                                      height: 60,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFDDE4F3),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Icon(
                                        Icons.camera_alt,
                                        color: primary,
                                        size: 30,
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    Text(
                                      "Upload Your Post",
                                      style: GoogleFonts.poppins(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: primary,
                                      ),
                                    ),

                                    const SizedBox(height: 6),
                                    Text(
                                      "Tap to browse or drag & drop",
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: primary.withOpacity(0.7),
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 18,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFDDE4F3),
                                        borderRadius: BorderRadius.circular(22),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.upload,
                                            color: primary,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            "Choose File",
                                            style: GoogleFonts.poppins(
                                              fontSize: 16,
                                              color: primary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: SizedBox.expand(
                                    // 👈 IMPORTANT FIX
                                    child: kIsWeb
    ? Image.network(
        selectedImage!.path,
        fit: BoxFit.cover,
      )
    : Image.network(
        selectedImage!.path,
        fit: BoxFit.cover,
      )
                                  ),
                                ),
                        ),
                      ),

                      SizedBox(height: size.height * 0.03),

                      /// CAPTION BOX
                      Container(
                        padding: const EdgeInsets.all(16),
                        height: size.height * 0.18,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(33),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 10),
                          ],
                        ),
                        child: TextField(
                          controller: captionController,
                          maxLines: null,
                          expands: true,
                          decoration: InputDecoration(
                            hintText: "Write a caption ...",
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.poppins(
                              fontSize: 16,
                              color: primary,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: size.height * 0.03),

                      Row(
                        children: [
                          Expanded(
                            child: _tagButton(
                              "Add Location",
                              Icons.location_on,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: _tagButton("Tag People", Icons.person),
                          ),
                          const SizedBox(width: 6),
                          Expanded(child: _tagButton("Add Topic", Icons.tag)),
                        ],
                      ),

                      SizedBox(height: size.height * 0.04),

                      GestureDetector(
                        onTap: () async {
                          if (selectedImage == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please select image"),
                              ),
                            );
                            return;
                          }

                          try {
                            // 👇 STEP 1: Upload image
                            final imageUrl = await ApiService.uploadImage(
                              selectedImage!,
                            );

                            // 👇 STEP 2: Create post with image
                            await PostFunctions.createPost(
                              caption: captionController.text,
                              imageUrl: imageUrl,
                            );
                            if (!mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Post Uploaded Successfully"),
                              ),
                            );

                            captionController.clear();
                            setState(() {
                              selectedImage = null;
                            });
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Error: $e")),
                            );
                          }
                        },
                        child: Container(
                          width: 228,
                          height: 66,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: const LinearGradient(
                              colors: [Colors.white, Color(0xFF19305B)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Post",
                              style: GoogleFonts.poppins(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: primary,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: size.height * 0.02),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tagButton(String text, IconData icon) {
    const primary = Color(0xFF19305B);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(91),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: primary),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis, // 👈 important
              style: GoogleFonts.poppins(
                fontSize: 11, // 👈 thora chota
                color: primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

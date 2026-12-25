import 'package:flutter/material.dart';

class FarmerCommunityScreen extends StatefulWidget {
  final String selectedLanguage; // Language preference passed from the previous screen
  const FarmerCommunityScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<FarmerCommunityScreen> createState() => _FarmerCommunityScreenState();
}

class _FarmerCommunityScreenState extends State<FarmerCommunityScreen> {
  @override
  Widget build(BuildContext context) {
    // LOGIC: Localization handler for the AppBar title
    String title = widget.selectedLanguage == "Urdu" ? "کسان اتحاد" : "Farmer Community";

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A), // Deep Forest Black theme
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: const Color(0xFF161D16),
        centerTitle: true,
      ),
      // BODY: A scrollable list of community posts
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: 5,
        itemBuilder: (context, index) => _buildPostCard(index),
      ),
      // FLOATING ACTION BUTTON: Primary trigger to create a new post with a photo
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFC5FF4A),
        child: const Icon(Icons.add_a_photo_rounded, color: Colors.black),
        onPressed: () {}, // Logic for opening camera/gallery goes here
      ),
    );
  }

  // WIDGET: Specialized card component for individual community posts
  Widget _buildPostCard(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(25),
        // .withValues(alpha: ...) is used for modern precision instead of .withOpacity
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER: User profile information and post timestamp
          Row(
            children: [
              const CircleAvatar(
                  backgroundColor: Color(0xFF1B5E20),
                  child: Icon(Icons.person, color: Colors.white)
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Kisan Bhai", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(
                      "2 hours ago",
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.3), fontSize: 10)
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_vert, color: Colors.white38),
            ],
          ),
          const SizedBox(height: 15),

          // CONTENT: The text of the farmer's question or update
          const Text(
            "Meri gandum ki fasal mein ye masla aa raha hai, koi mashwara dein?",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 15),

          // MEDIA: Placeholder for the post's image
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
                height: 200,
                color: Colors.white10,
                child: const Center(child: Icon(Icons.image, color: Colors.white24, size: 50))
            ),
          ),
          const SizedBox(height: 15),

          // FOOTER: Interaction stats (Likes and Comments)
          Row(
            children: [
              const Icon(Icons.favorite_border_rounded, color: Colors.redAccent, size: 20),
              const SizedBox(width: 5),
              const Text("24", style: TextStyle(color: Colors.white38)),
              const SizedBox(width: 20),
              const Icon(Icons.chat_bubble_outline_rounded, color: Color(0xFFC5FF4A), size: 20),
              const SizedBox(width: 5),
              const Text("8 Comments", style: TextStyle(color: Colors.white38)),
            ],
          ),
        ],
      ),
    );
  }
}
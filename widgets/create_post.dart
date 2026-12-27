import 'package:flutter/material.dart';

class CreatePost extends StatelessWidget {
  final String profileImage;

  const CreatePost({
    super.key,
    required this.profileImage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipOval(
            child: Image.network(
              profileImage,
              width: 42,
              height: 42,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const CircleAvatar(
                  child: Icon(Icons.person),
                );
              },
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Text(
                "What's in Your Mind?",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black87,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          const Icon(
            Icons.image,
            color: Colors.green,
            size: 27,
          ),
        ],
      ),
    );
  }
}

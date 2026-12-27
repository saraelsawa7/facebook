import 'package:flutter/material.dart';

class PostCard extends StatefulWidget {
  final String name;
  final String time;
  final String avatarUrl;
  final String imageUrl;
  final String caption;

  const PostCard({
    super.key,
    required this.name,
    required this.time,
    required this.avatarUrl,
    required this.imageUrl,
    required this.caption,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
bool liked = false;
bool bookmarked = false;

Widget profileImage() {
return ClipOval(
child: Image.network(
widget.avatarUrl,
width: 42,
height: 42,
fit: BoxFit.cover,
errorBuilder: (context, error, stackTrace) {
return const CircleAvatar(
child: Icon(Icons.person),
);
},
),
);
}

@override
Widget build(BuildContext context) {
return Container(
color: Colors.white,
margin: const EdgeInsets.only(bottom: 8),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
// Post Header

Padding(
padding: const EdgeInsets.all(12),
child: Row(
children: [
profileImage(),

const SizedBox(width: 10),

Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
widget.name,
style: const TextStyle(
fontWeight: FontWeight.bold,
fontSize: 15,
),
),

Row(
children: [
Text(
widget.time,
style: const TextStyle(
color: Colors.grey,
fontSize: 12,
),
),

const SizedBox(width: 4),

const Icon(
Icons.public,
size: 13,
color: Colors.grey,
),
],
),
],
),
),

const Icon(Icons.more_horiz),
],
),
),

// Caption

Padding(
padding: const EdgeInsets.symmetric(horizontal: 12),
child: Text(
widget.caption,
style: const TextStyle(fontSize: 14),
),
),

const SizedBox(height: 10),

// Post Image

Image.network(
widget.imageUrl,
width: double.infinity,
height: 320,
fit: BoxFit.cover,
errorBuilder: (context, error, stackTrace) {
return Container(
height: 320,
color: Colors.grey.shade200,
child: const Icon(Icons.image, size: 45),
);
},
),

// Reactions

Padding(
padding: const EdgeInsets.symmetric(
horizontal: 12,
vertical: 10,
),
child: Row(
children: [
const Icon(
Icons.thumb_up,
size: 17,
color: Color(0xFF1877F2),
),

const SizedBox(width: 5),

Text(
liked ? '121' : '120',
style: const TextStyle(
color: Colors.grey,
fontSize: 13,
),
),

const Spacer(),

const Text(
'40 Comments',
style: TextStyle(
color: Colors.grey,
fontSize: 13,
),
),
],
),
),

const Divider(height: 1),

// Actions

Row(
children: [
Expanded(
child: TextButton.icon(
onPressed: () {
setState(() {
liked = !liked;
});
},
icon: Icon(
Icons.thumb_up_alt_outlined,
size: 19,
color: liked
? const Color(0xFF1877F2)
: Colors.grey.shade700,
),
  label: Text(
    'Like',
    style: TextStyle(
      color: liked
          ? const Color(0xFF1877F2)
          : Colors.grey.shade700,
    ),
  ),
),
),

  Expanded(
    child: TextButton.icon(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Comments are not connected yet'),
          ),
        );
      },
      icon: Icon(
        Icons.mode_comment_outlined,
        size: 19,
        color: Colors.grey.shade700,
      ),
      label: Text(
        'Comment',
        style: TextStyle(
          color: Colors.grey.shade700,
        ),
      ),
    ),
  ),

  Expanded(
    child: TextButton.icon(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Share is not connected yet'),
          ),
        );
      },
      icon: Icon(
        Icons.share_outlined,
        size: 19,
        color: Colors.grey.shade700,
      ),
      label: Text(
        'Share',
        style: TextStyle(
          color: Colors.grey.shade700,
        ),
      ),
    ),
  ),

  IconButton(
    onPressed: () {
      setState(() {
        bookmarked = !bookmarked;
      });
    },
    icon: Icon(
      bookmarked
          ? Icons.bookmark
          : Icons.bookmark_border,
      color: bookmarked
          ? const Color(0xFF1877F2)
          : Colors.grey,
    ),
  ),
],
),

  const Divider(
    thickness: 7,
    color: Color(0xFFF0F2F5),
  ),
],
),
);
}
}

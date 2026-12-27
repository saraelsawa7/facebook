import 'package:flutter/material.dart';

import '../widgets/home_app_bar.dart';
import '../widgets/navigation.dart';
import '../widgets/create_post.dart';
import '../widgets/story_card.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
int selectedIndex = 0;

// Profile Image

final String profileImage =
'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200';

// Stories Data

final List<Map<String, String>> stories = [
{
'name': 'Create a Story',
'image':
'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=400',
'avatar': '',
},
{
'name': 'clara',
'image':
'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
'avatar':
'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100',
},
{
'name': 'Sara',
'image':
'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=400',
'avatar':
'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
},
{
'name': 'farida',
'image':
'https://images.unsplash.com/photo-1500534623283-312aade485b7?w=400',
'avatar':
'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
},
{
'name': 'Emma',
'image':
'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=400',
'avatar':
'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=100',
},
];

// Posts Data

final List<Map<String, String>> posts = [
{
'name': 'sara',
'time': '8h',
'avatar':
'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
'image':
'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=900',
'caption': 'A little moment of peace 🌿',
},
{
'name': 'Maya',
'time': '12h',
'avatar':
'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100',
'image':
'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=900',
'caption': 'Beautiful places, beautiful memories ✨',
},
{
'name': 'Sarah',
'time': '1d',
'avatar':
'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
'image':
'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=900',
'caption': 'Enjoying the little things in life ❤️',
},
];

// Stories Section

Widget storiesSection() {
return SizedBox(
height: 205,
child: ListView.builder(
scrollDirection: Axis.horizontal,
padding: const EdgeInsets.symmetric(horizontal: 12),
itemCount: stories.length,
itemBuilder: (context, index) {
final story = stories[index];

return StoryCard(
name: story['name']!,
imageUrl: story['image']!,
avatarUrl: story['avatar']!,
isFirst: index == 0,
);
},
),
);
}

// Posts Section

Widget postsSection() {
return Column(
children: posts.map((post) {
return PostCard(
name: post['name']!,
time: post['time']!,
avatarUrl: post['avatar']!,
imageUrl: post['image']!,
caption: post['caption']!,
);
}).toList(),
);
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFFF0F2F5),

body: SafeArea(
child: Column(
children: [

// Facebook App Bar

Container(
color: Colors.white,
child: Column(
children: [
const HomeAppBar(),

FacebookNavigation(
selectedIndex: selectedIndex,
onTap: (index) {
setState(() {
selectedIndex = index;
});
},
),
],
),
),

// Home Feed

Expanded(
child: ListView(
children: [

// Create Post

Container(
color: Colors.white,
child: Column(
children: [
CreatePost(
profileImage: profileImage,
),

const Divider(height: 1),

const SizedBox(height: 10),

  storiesSection(),

  const SizedBox(height: 12),
],
),
),

  // Posts

  postsSection(),
],
),
),
],
),
),
);
}
}

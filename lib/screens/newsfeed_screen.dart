import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/newsfeed_card.dart';

class Post {
  final String name;
  final String date;
  final String text;
  final String? imageAsset; // null = no image
  final int likes;
  final int comments;
  final int shares;

  const Post({
    required this.name,
    required this.date,
    required this.text,
    this.imageAsset,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
  });
}

const List<Post> posts = [
  
  Post(
    name: 'Clarence Sebastiane Belen',
    date: 'December 11, 2026',
    text: 'haha pa cute e no.',
    imageAsset: 'assets/images/dog.png',
    likes: 45,
    comments: 8,
    shares: 3,
  ),
  Post(
    name: "Tiffany Lupena",
    date: 'December 10, 2026',
    text: "Cute mo Seb <33",
    likes: 30,
    comments: 5,
    shares: 1,
  ),
  Post(
    name: 'Maria Santos',
    date: 'December 9, 2026',
    text: 'Beautiful day in Quezon City! Anyone up for coffee later?',
    likes: 24,
    comments: 5,
    shares: 2,
  ),
  Post(
    name: 'John Dela Cruz',
    date: 'December 8, 2026',
    text: 'Just finished my Flutter project. Hot reload is magic!',
    likes: 58,
    comments: 12,
    shares: 4,
  ),
  Post(
    name: 'Anna Reyes',
    date: 'December 7, 2026',
    text: "Throwback to our last trip. Can't wait for the next one!",
    imageAsset: 'assets/images/friend.png',
    likes: 102,
    comments: 20,
    shares: 9,
  ),
  Post(
    name: 'Carlo Mendoza',
    date: 'December 6, 2026',
    text: 'Group study at the library tonight. Who is joining?',
    likes: 17,
    comments: 6,
    shares: 0,
  ),
  Post(
    name: 'Liza Garcia',
    date: 'December 5, 2026',
    text: 'Tried a new siopao na pusa recipe today. It turned out great!',
    imageAsset: 'assets/images/Siopao.png',
    likes: 76,
    comments: 14,
    shares: 5,
  ),
  Post(
    name: 'Mark Villanueva',
    date: 'December 4, 2026',
    text: 'Basketball practice on Saturday morning. Bring water!',
    likes: 12,
    comments: 3,
    shares: 1,
  ),
  Post(
    name: 'Jessa Ramos',
    date: 'December 3, 2026',
    text: 'Finally finished all my requirements for this semester.',
    likes: 88,
    comments: 19,
    shares: 6,
  ),
  Post(
    name: 'Paolo Aquino',
    date: 'December 2, 2026',
    text: 'Sunset at the bay was unreal today.',
    imageAsset: 'assets/images/sunset.png',
    likes: 130,
    comments: 22,
    shares: 11,
  ),
];

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsFeedCard(
          name: post.name,
          date: post.date,
          text: post.text,
          imageAsset: post.imageAsset,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
        );
      },
    );
  }
}
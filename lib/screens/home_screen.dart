import 'package:flutter/material.dart';
import 'package:chirper/models/tweet.dart';
import 'package:chirper/widgets/tweet_card.dart';
import 'package:chirper/widgets/tweet_composer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Tweet> _tweets = [
    Tweet(
      id: '1',
      userName: 'John Doe',
      userHandle: '@john_doe',
      userAvatar: 'https://i.pravatar.cc/150?img=12',
      content:
          'Just finished building an amazing React app with TypeScript! The developer experience is incredible. 🚀 #ReactJS #TypeScript',
      timeAgo: '621d',
      comments: 8,
      retweets: 12,
      likes: 45,
      isVerified: true,
    ),
    Tweet(
      id: '2',
      userName: 'Jane Smith',
      userHandle: '@jane_smith',
      userAvatar: 'https://i.pravatar.cc/150?img=45',
      content:
          'Working on some new UI designs today. Clean, minimal interfaces are always my favorite to create. What\'s your preferred design style?',
      timeAgo: '621d',
      comments: 15,
      retweets: 23,
      likes: 78,
      isVerified: false,
    ),
    Tweet(
      id: '3',
      userName: 'Tech Guru',
      userHandle: '@tech_guru',
      userAvatar: 'https://i.pravatar.cc/150?img=33',
      content:
          'The future of web development is looking bright with all these amazing new frameworks and tools. What are you most excited about?',
      timeAgo: '621d',
      comments: 0,
      retweets: 0,
      likes: 0,
      isVerified: true,
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Chirper'),
      ),
      body: Column(
        children: [
          const Divider(height: 1),
          // Tweet Composer
          const TweetComposer(),
          const Divider(height: 1, thickness: 8, color: Color(0xFFF5F5F5)),
          // Tweet List
          Expanded(
            child: ListView.separated(
              itemCount: _tweets.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return TweetCard(tweet: _tweets[index]);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            activeIcon: Icon(Icons.message),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
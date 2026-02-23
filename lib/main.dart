import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Class para sa user (used for stories)
class Person {
  final String name;
  final String imageUrl;

  const Person({required this.name, required this.imageUrl});
}

// Data class para sa Post ng mga tao person
class Post {
  final String username;
  final String userImageUrl;
  final List<String> postImageUrls;
  final String caption;
  final String timeAgo;

  const Post({
    required this.username,
    required this.userImageUrl,
    required this.postImageUrls,
    required this.caption,
    required this.timeAgo,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsfeedHome(),
    );
  }
}

class NewsfeedHome extends StatelessWidget {
  const NewsfeedHome({super.key});

  // ito ung mga tao na story
  final List<Person> stories = const [
    Person(name: 'Anne', imageUrl: 'https://picsum.photos/seed/anne/200'),
    Person(name: 'Abegail', imageUrl: 'https://picsum.photos/seed/abegail/200'),
    Person(name: 'Mike', imageUrl: 'https://picsum.photos/seed/mike/200'),
    Person(name: 'Jennie', imageUrl: 'https://picsum.photos/seed/jennie/200'),
    Person(name: 'Chris', imageUrl: 'https://picsum.photos/seed/chris/200'),
    Person(name: 'Lisa', imageUrl: 'https://picsum.photos/seed/lisa/200'),
  ];
  //ito ung dashboard at mga posting
  final List<Post> posts = const [
    Post(
      username: 'Anne Del Rosario',
      userImageUrl: 'https://picsum.photos/seed/dev/200',
      postImageUrls: [
        'https://picsum.photos/seed/post1/600/400',
        'https://picsum.photos/seed/post4/600/400',
        'https://picsum.photos/seed/post5/600/400',
      ],
      caption: '',
      timeAgo: '5m',
    ),
    Post(
      username: 'Jennie Montia',
      userImageUrl: 'https://picsum.photos/seed/nature/200',
      postImageUrls: ['https://picsum.photos/seed/post2/600/400'],
      caption: '⛰️✨',
      timeAgo: '30m',
    ),
    Post(
      username: 'Eddie Ybut',
      userImageUrl: 'https://picsum.photos/seed/foodie/200',
      postImageUrls: ['https://picsum.photos/seed/post3/600/400'],
      caption: '🗺️',
      timeAgo: '2h',
    ),
    Post(
      username: 'Abegail Palma',
      userImageUrl: 'https://picsum.photos/seed/nature/200',
      postImageUrls: ['https://picsum.photos/seed/post6/600/400'],
      caption: '😄',
      timeAgo: '4h',
    ),
  ];

  // Ito ung tumutulong para mag function si Story
  Widget createStoryItem() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey[300],
            child: const Icon(Icons.add, size: 30, color: Colors.black),
          ),
          const SizedBox(height: 5),
          const Text("Create Story"),
        ],
      ),
    );
  }

  Widget storyItem(Person person) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(person.imageUrl),
          ),
          const SizedBox(height: 5),
          Text(person.name),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: const Text(
          "Socmedall",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Icon(Icons.menu, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 12),
                Text(
                  "Searching Friend",
                  style: TextStyle(color: Colors.grey),
                )
              ],
            ),
          ),
          // Stories
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: stories.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return createStoryItem();
                }
                final person = stories[index - 1];
                return storyItem(person);
              },
            ),
          ),
          const Divider(thickness: 1, height: 1),
          // Naiiscroll ung mga ung newsfeed
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return ThreadsPostCard(post: post);
              },
            ),
          ),
        ],
      ),
      //ITO ANG IDINAGDAG NA BAHAGI PARA SA BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wechat_outlined),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: 'Create',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
        },
      ),
    );
  }
}

//Siya ung nag didisplay ng image na nag post
class PostImages extends StatelessWidget {
  final List<String> imageUrls;
  const PostImages({super.key, required this.imageUrls});

  @override
  Widget build(BuildContext context) {
    if (imageUrls.length == 1) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10.0),
        child: Image.network(imageUrls.first),
      );
    }
    return SizedBox(
      height: 300,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.network(imageUrls[index]),
            ),
          );
        },
      ),
    );
  }
}


class ThreadsPostCard extends StatelessWidget {
  final Post post;

  const ThreadsPostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Column for the profile picture and the vertical line
          Column(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(post.userImageUrl),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: 1,
                height: 50,
                child: Container(color: Colors.grey.shade300),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      post.username,
                      style:
                      const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Row(
                      children: [
                        Text(post.timeAgo,
                            style: const TextStyle(color: Colors.grey)),
                        const SizedBox(width: 8),
                        const Icon(Icons.more_horiz, color: Colors.grey),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Caption text
                Text(post.caption, style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 12),

                PostImages(imageUrls: post.postImageUrls),

                const SizedBox(height: 12),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.favorite_border),
                      onPressed: () {},
                      iconSize: 24,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.mode_comment_outlined),
                      onPressed: () {},
                      iconSize: 22,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.repeat),
                      onPressed: () {},
                      iconSize: 24,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.send_outlined),
                      onPressed: () {},
                      iconSize: 22,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

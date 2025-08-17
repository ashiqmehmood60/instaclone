import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instaclone/Account.dart';

import 'package:remixicon/remixicon.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List<Map<String, String>> stories = [
    {"name": "Your Story", "image": "assets/ashiq.png"},
    {"name": "Ricko", "image": "assets/picture3.jpg"},
    {"name": "Hina", "image": "assets/picture4.jpg"},
    {"name": "Zain", "image": "assets/picture1.jpg"},
    {"name": "Fahad", "image": "assets/picture2.jpg"},
    {"name": "Arbaz", "image": "assets/picture3.jpg"},
  ];
  final List<Map<String, String>> posts = [
    {
      "username": "Hina",
      "profile": "assets/picture4.jpg",
      "image": "assets/picture4.jpg",
      "caption": "Love this view 🏞️",
    },
    {
      "username": "ZAIN",
      "profile": "assets/picture1.jpg",
      "image": "assets/picture1.jpg",
      "caption": "Hiking adventure 🥾",
    },
    {
      "username": "FAHAD",
      "profile": "assets/picture2.jpg",
      "image": "assets/picture2.jpg",
      "caption": "Hiking adventure 🥾",
    },
    {
      "username": "ARBAZ",
      "profile": "assets/picture5.jpg",
      "image": "assets/picture5.jpg",
      "caption": "Hiking adventure 🥾",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text(
            "Instagram",
            style: TextStyle(
              fontFamily: "Dancing",
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.w700,
            ),
          ),
          actions: [
            Icon(Icons.favorite, size: 35, color: Colors.white),
            SizedBox(width: 15),
            Icon(
              FontAwesomeIcons.facebookMessenger,
              size: 29,
              color: Colors.white,
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              backgroundColor: Colors.black,
              icon: Icon(CupertinoIcons.home, size: 35, color: Colors.white60),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.search,
                size: 35,
                color: Colors.white60,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.create,
                size: 35,
                color: Colors.white60,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                RemixIcons.instagram_line,
                size: 35,
                color: Colors.white60,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Account()),
                  );
                },
                child: CircleAvatar(
                  radius: 16,
                  backgroundImage: AssetImage('assets/ashiq1.png'),
                ),
              ),

              label: '',
            ),
          ],
        ),
        body: ListView(
          children: [
            // 🟣 STORIES SECTION
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  final story = stories[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: index == 0 ? Colors.grey : Colors.pink,
                                  width: 3,
                                ),
                                image: DecorationImage(
                                  image: AssetImage(story["image"]!),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            if (index == 0)
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.blue,
                                  ),
                                  child: Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Text(
                          story["name"]!,
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // 🟢 POSTS SECTION
            ...posts.map((post) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Username + Profile Row
                  ListTile(
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(post["profile"]!),
                    ),
                    title: Text(
                      post["username"]!,
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    trailing: Icon(Icons.more_vert, color: Colors.white),
                  ),

                  // Post Image
                  Image.asset(post["image"]!, fit: BoxFit.cover),

                  // Action Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.favorite_border, color: Colors.white),
                        SizedBox(width: 15),
                        Icon(Icons.comment_outlined, color: Colors.white),
                        SizedBox(width: 15),
                        Icon(Icons.arrow_forward, color: Colors.white),
                        Spacer(),
                        Icon(Icons.bookmark_border, color: Colors.white),
                      ],
                    ),
                  ),

                  // Caption
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "${post["username"]!} ${post["caption"]!}",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 15),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

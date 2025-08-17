import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instaclone/homepage.dart';
import 'package:remixicon/remixicon.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text(
            'aashiq._.mehmood',
            style: TextStyle(color: Colors.white),
          ),
          automaticallyImplyLeading: false,
          actions: [
            Icon(RemixIcons.threads_fill, color: Colors.white),
            SizedBox(width: 20),
            Icon(Icons.add_box, color: Colors.white),
            SizedBox(width: 20),
            Icon(Icons.more_vert_outlined, color: Colors.white),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              backgroundColor: Colors.black,
              icon: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Homepage()),
                  );
                },
                child: Icon(
                  CupertinoIcons.home,
                  size: 35,
                  color: Colors.white60,
                ),
              ),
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
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: Stack(
                          children: [
                            // 🔵 Circular Profile Image
                            CircleAvatar(
                              radius: 38,
                              backgroundImage: AssetImage('assets/ashiq1.png'),
                            ),

                            // 🔵 Add Button Positioned Bottom-Right
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.add,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 30),
                      Column(
                        children: [
                          Text(
                            "Flutter Developer",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              Text(
                                "6",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(width: 90),
                              Text(
                                "75",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(width: 90),
                              Text(
                                "89",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              Text(
                                "Posts",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(width: 30),
                              Text(
                                "Followers",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(width: 30),
                              Text(
                                "Following",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    "IDEAS INTO CODE ",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Icon(Icons.lightbulb, color: Colors.yellow),
                ],
              ),
              Row(
                children: [
                  Text(
                    "POST ABOUT TECH  ",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Icon(Icons.code, color: Colors.yellow),
                ],
              ),
              Row(
                children: [
                  Text(
                    "DM FOR COLLAB ",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Icon(Icons.mark_email_unread, color: Colors.blue),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    height: 40,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade700,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        "edit profile",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    height: 40,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade700,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        "edit profile",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.grid_on_outlined, color: Colors.white, size: 35),
                  Icon(FontAwesomeIcons.video, color: Colors.white, size: 33),
                  Icon(
                    Icons.person_pin_outlined,
                    color: Colors.white,
                    size: 35,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

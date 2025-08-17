import 'package:flutter/material.dart';

class Stories extends StatefulWidget {
  const Stories({super.key});

  @override
  State<Stories> createState() => _StoriesState();
}

class _StoriesState extends State<Stories> {
  final List<String> profile = ['sofyan', 'hisham', 'safi', 'marwan', 'luis'];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: profile.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Column(
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.blue, width: 2),
                ),
                child: Image(image: AssetImage("assets/ashiq.png")),
              ),
              SizedBox(height: 5),
              Text(profile[index]),
            ],
          ),
        );
      },
    );
  }
}

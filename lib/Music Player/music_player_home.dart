import 'package:flutter/material.dart';
import 'package:flutter_example/Music%20Player/color.dart';

class MusicPlayerUI extends StatefulWidget {
  const MusicPlayerUI({super.key});

  @override
  State<MusicPlayerUI> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<MusicPlayerUI> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: myBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Back & Menu
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  customButton(
                    35,
                    const Icon(Icons.arrow_back_ios),
                  ),
                  customButton(
                    35,
                    const Icon(Icons.more_horiz),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Album Image
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: size.width * 0.75,
                    height: size.width * 0.75,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          darkShadowColor,
                          lightShadowColor,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: darkShadowColor,
                          offset: const Offset(8, 6),
                          blurRadius: 10,
                        ),
                        BoxShadow(
                          color: lightShadowColor,
                          offset: const Offset(-8, -6),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: size.width * 0.70,
                    height: size.width * 0.70,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                        "https://img.freepik.com/premium-photo/guitar-headphone-music-cartoon-vector-icon-illustration-music-holiday-icon-concept-isolated_839035-1114282.jpg?w=1480",
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Song Name
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "I Never Loved a Man the Way I Love You",
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 24,
                    color: myTextColor,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Singer
              Text(
                "Aretha Franklin",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: myTextColor,
                ),
              ),

              const SizedBox(height: 35),

              // Progress Bar
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: 25,
                    margin: const EdgeInsets.symmetric(horizontal: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: myBackgroundColor,
                      boxShadow: [
                        BoxShadow(
                          color: lightShadowColor,
                          offset: const Offset(2, 5),
                        ),
                        BoxShadow(
                          color: darkShadowColor,
                          offset: const Offset(-2, -5),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 22,
                    width: 150,
                    margin: const EdgeInsets.symmetric(horizontal: 35),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          secondaryLightColor,
                          secondaryDarkColor,
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "1:02",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: myTextColor,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      "3:22",
                      style: TextStyle(
                        color: myTextColor,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  customButton(
                    35,
                    const Icon(Icons.skip_previous),
                  ),
                  customButton(
                    50,
                    Icon(
                      Icons.play_arrow,
                      size: 60,
                      color: secondaryDarkColor,
                    ),
                  ),
                  customButton(
                    35,
                    const Icon(Icons.skip_next),
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget customButton(double radius, Widget icon) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          color: myBackgroundColor,
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: darkShadowColor,
              offset: const Offset(9, 7),
              blurRadius: 10,
            ),
            BoxShadow(
              color: lightShadowColor,
              offset: const Offset(-9, -7),
              blurRadius: 10,
            ),
          ],
        ),
        child: Center(child: icon),
      ),
    );
  }
}
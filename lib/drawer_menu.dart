// custom_drawer.dart

import 'package:flutter/material.dart';
import 'package:demo3/about.dart';
import 'package:demo3/browse.dart';
import 'package:demo3/log_in.dart'; // Ensure the path is correct for your LoginPage
import 'package:demo3/profile.dart';
import 'package:demo3/settings.dart';
import 'package:demo3/home.dart'; // Import the file where HomePage is defined

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Foreground content
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.8),
                  ),
                  child: const Text(
                    'User Info',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.home, color: Colors.black,size: 35,),
                  title: const Text('Home', style: TextStyle(color: Colors.black, fontSize: 25)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const Home_page()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.search, color: Colors.black,size: 35,),
                  title: const Text('Browse', style: TextStyle(color: Colors.black, fontSize: 25)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const Browse()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person, color: Colors.black,size: 35,),
                  title: const Text('Profile', style: TextStyle(color: Colors.black, fontSize: 25)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const Profile()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded, color: Colors.black,size: 35,),
                  title: const Text('About', style: TextStyle(color: Colors.black,
                  fontSize: 25)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const About()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.settings, color: Colors.black,size: 35,),
                  title: const Text('Settings', style: TextStyle(color: Colors.black, fontSize: 25)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const Settings()),
                    );
                  },
                ),
              ],
            ),
          ),
          // Background image and power button at the bottom
          Stack(
            children: [
              Container(
                height: 200, // Adjust height as needed
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8YWJzdHJhY3R8ZW58MHx8MHx8fDA%3D"),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50),

                  child: IconButton(
                    icon: const Icon(
                      Icons.power_settings_new, // Power icon
                      size: 80, // Icon size
                      color: Colors.black,

                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginPage()),
                      );
                    }, // Navigate to LoginPage when button is pressed
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

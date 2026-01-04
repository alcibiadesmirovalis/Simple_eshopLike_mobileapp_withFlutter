import 'package:demo3/about.dart';
import 'package:demo3/browse.dart';
import 'package:demo3/drawer_menu.dart';
import 'package:demo3/home.dart';
import 'package:demo3/log_in.dart'; // Ensure the path is correct for your LoginPage
import 'package:demo3/profile.dart';
import 'package:demo3/settings.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // Function to navigate to LoginPage
  void _toggleButton() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),
      drawer: CustomDrawer(),
      body: Container(
        color: Colors.blue[200],
        child: const Center(
          child: Text(
            'Welcome to the Profile!',
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

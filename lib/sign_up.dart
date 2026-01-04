import 'package:demo3/log_in.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sign in'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Circular Image Container
                const SizedBox(height: 40),
                // Username TextField
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                      labelText: 'First Name',
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                // Password TextField
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                      labelText: 'Last name',
                    ),
                    obscureText: true,
                  ),
                ),
                const SizedBox(height: 14),

                Container(
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                      labelText: 'Email',
                    ),
                    obscureText: true,
                  ),
                ),

                const SizedBox(height: 14),

                Container(
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                      labelText: 'Last name',
                    ),
                    obscureText: true,
                  ),
                ),

                const SizedBox(height: 14),

                Container(
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                      labelText: 'Number',
                    ),
                    obscureText: true,
                  ),
                ),

                const SizedBox(height: 30),

                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) =>  LoginPage()),
                    );
                  },
                  style: TextButton.styleFrom(
                    minimumSize: Size(250, 70),
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue[400], // Background color
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Submit',
                    style: TextStyle(
                      fontSize: 25,
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

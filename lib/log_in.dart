import 'package:flutter/material.dart';
import 'home.dart';  // Import the Home_page widget
import 'sign_up.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
        backgroundColor: Colors.blue[400],
      ),
      backgroundColor: Colors.yellow[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Circular Image Container
                SizedBox(
                  height: 200,
                  width: 200, // Ensures a perfect circle
                  child: ClipOval(
                    child: Image.network(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcST9uo-kXIw4kt5Z7pCEf-6hSwhO9nPTMIy28sSqv7xRlLVjxomrP5Ql5RPqOhmUlLF9No&usqp=CAU",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Username TextField
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                      labelText: 'Username',
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Password TextField
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                      labelText: 'Password',
                    ),
                    obscureText: true,
                  ),
                ),
                const SizedBox(height: 20),
                // Sign Up Button
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUp()),
                    );
                  },
                  style: TextButton.styleFrom(
                    minimumSize: const Size(250, 70),
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue[400], // Background color
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 25,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Login Button
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const Home_page()),
                    );
                  },
                  style: TextButton.styleFrom(
                    minimumSize: const Size(250, 70),
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue[400], // Background color
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Login',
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

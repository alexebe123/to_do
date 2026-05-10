import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Color.fromARGB(255, 3, 25, 86),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 110,
                  height: 110,
                  child: CircularProgressIndicator(
                    value: 0.7, // القيمة من 0.0 إلى 1.0
                    strokeWidth: 5,
                    backgroundColor: Color.fromARGB(255, 235, 5, 255),
                    valueColor: Animation.fromValueListenable(
                      AlwaysStoppedAnimation<Color>(
                        Color.fromARGB(255, 29, 51, 112),
                      ),
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(
                    'assets/images/1.webp', // Replace with your actual image path
                  ),
                ),
              ],
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.white),
              title: Text('Home', style: TextStyle(color: Colors.white)),
              onTap: () {
                // Handle Home tap
              },
            ),
            ListTile(
              leading: Icon(Icons.settings, color: Colors.white),
              title: Text('Settings', style: TextStyle(color: Colors.white)),
              onTap: () {
                // Handle Settings tap
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text('Home Screen')),
      body: Center(child: Text('Home Screen')),
    );
  }
}

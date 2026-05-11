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
            SizedBox(height: 10),
            // arrow back button with circular border
            Align(
              alignment: Alignment.topRight,
              child: SizedBox(
                width: 60,
                height: 60,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.2),
                      ),
                    ),
                    // الزر
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromARGB(255, 3, 25, 86),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 6), // Add some spacing
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: Icon(
                              Icons.arrow_back_ios,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Add the profile picture and name
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 1), // Add some spacing
                Row(
                  children: [
                    SizedBox(width: 20), // Add some spacing
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 90,
                          height: 90,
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
                        SizedBox(
                          width: 80,
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(
                              'assets/images/1.webp', // Replace with your actual image path
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 30), // Add some spacing
                Row(
                  children: [
                    SizedBox(width: 20), // Add some spacing
                    Text(
                      'Ala Eddine Abbassi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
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
                  title: Text(
                    'Settings',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    // Handle Settings tap
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text('Home Screen')),
      body: Center(child: Text('Home Screen')),
    );
  }
}

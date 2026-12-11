import 'package:flutter/material.dart';
import 'login_page.dart';

class Onboarding1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(Icons.home, size: 100, color: Colors.pink),

            SizedBox(height: 20),

            Text(
              "Find Your Perfect Room",
              style: TextStyle(fontSize: 24),
            ),

            SizedBox(height: 10),

            Text("Discover rooms that match your needs."),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Onboarding2(),
                  ),
                );
              },
              child: Text("Next"),
            ),

          ],
        ),
      ),
    );
  }
}


class Onboarding2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(Icons.people, size: 100, color: Colors.pink),

            SizedBox(height: 20),

            Text(
              "Find Compatible Roommates",
              style: TextStyle(fontSize: 24),
            ),

            SizedBox(height: 10),

            Text("Connect with people who match your lifestyle."),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Onboarding3(),
                  ),
                );
              },
              child: Text("Next"),
            ),

          ],
        ),
      ),
    );
  }
}


class Onboarding3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(Icons.favorite, size: 100, color: Colors.pink),

            SizedBox(height: 20),

            Text(
              "Live Better Together",
              style: TextStyle(fontSize: 24),
            ),

            SizedBox(height: 10),

            Text("Find a place where you feel at home."),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginPage(),
                  ),
                );
              },
              child: Text("Get Started"),
            ),

          ],
        ),
      ),
    );
  }
}
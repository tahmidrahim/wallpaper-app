import 'package:flutter/material.dart';
import 'package:wallpaper_app/gradientColor.dart';
import 'package:wallpaper_app/screens/home_page.dart';

class welcomePage extends StatelessWidget {
  const welcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Source - https://stackoverflow.com/a
          // Posted by NearHuscarl, modified by community. See post 'Timeline' for change history
          // Retrieved 2026-01-03, License - CC BY-SA 4.0
          GradientText(
            'Welcome',
            style: const TextStyle(fontSize: 50),
            gradient: LinearGradient(
              colors: [Colors.white70, Colors.blue.shade900],
            ),
          ),

          SizedBox(height: 300),
          InkWell(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return HomePage();
                  },
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white60,
              ),
              child: Icon(Icons.arrow_right, size: 60, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

// Source - https://stackoverflow.com/a
// Posted by NearHuscarl, modified by community. See post 'Timeline' for change history
// Retrieved 2026-01-03, License - CC BY-SA 4.0

import 'package:flutter/material.dart';
import 'package:gh_kk/pages/login.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    final height=size.height;
    final width=size.width;
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'image/pic.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Overlay with centered text
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: height*0.4,),
                Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: height*0.015,),
                Text(
                  "Enter your details",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),
                SizedBox(
                  height: height*0.4,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    minimumSize: Size(200, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),


                  ),
                  onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()),
                  );
                  }, child: Text("Next")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

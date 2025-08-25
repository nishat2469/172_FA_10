import 'package:flutter/material.dart';
import 'package:gh_kk/pages/login.dart';
 class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup>{

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child:  Image.asset('image/pic.jpg',fit: BoxFit.cover,),
          ),
          Positioned(child: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios_new,color: Colors.white,)),
          ),
          Center(
            child: Column(
              children: [
                Expanded(
                  flex:1,
                  child: SizedBox(height: 100,), 
                ),
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),

                      )
                    ),
                    child: Column(
                      children: [
                        Text("Get Started",style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple
                        ),),
                        SizedBox(height: 20,),
                        TextField(
                          decoration: InputDecoration(
                            labelText: "Email",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),
                        TextField(
                          decoration: InputDecoration(
                            labelText: "password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            )
                          ),
                        ),
                        SizedBox(height: 10,),
                        TextField(
                          decoration: InputDecoration(
                            labelText: "Confirm Password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            )
                          ),
                        ),
                        SizedBox(height: 20,),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            foregroundColor: Colors.white,
                            minimumSize: Size(200, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            )
                          ),
                          
                          onPressed: (){}, child:Text("Sign Up"),),
                          Row(
                            children: [
                              Text("Already have an account?"),
                              TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder:(context)=>Login()));},
                               child: Text("Sign In",style: TextStyle(
                                color: Colors.purple,
                                fontWeight: FontWeight.bold
                               ),))
                            ],
                          )
                      ],
                    ),
                    

                ))
              ],
            ),
          )
        ],
      ),
    );
  }
}
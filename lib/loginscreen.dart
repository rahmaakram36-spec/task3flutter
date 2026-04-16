import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: Colors.black),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Get started with carzy!",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Create an account",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),

              Container( 
                width: double.infinity, 
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.black87, 
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: Text("Login", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(6, 41, 94, 1),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text("Sign up", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              Text("Email", style: TextStyle(color: Colors.black, fontStyle: FontStyle.italic,
               fontWeight: FontWeight.bold)),
              SizedBox(height: 10),

              Container(
                width: double.infinity, 
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.black),
                ),
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.only(left: 20),
                child: Text("Username@gmail.com", style: TextStyle(color: Colors.grey)),
              ),

              SizedBox(height: 10),

              Text("Password", style: TextStyle(color: Colors.black, fontStyle: FontStyle.italic,fontWeight: FontWeight.bold)),
              SizedBox(height: 10),

              passwordcontainer("**********"),

              SizedBox(height: 10),

              Text("Confirm Password", style: TextStyle(color: Colors.black, fontStyle: FontStyle.italic,fontWeight: FontWeight.bold)),
              SizedBox(height: 10),

              passwordcontainer("**********"),

              SizedBox(height: 20),

              Container( 
                width: double.infinity, 
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Color.fromRGBO(6, 41, 94, 1),
                ),
                alignment: Alignment.center,
                child: Text("Sign up", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget passwordcontainer(String text) {
    return Container(
      width: double.infinity, 
      height: 50,
      padding: EdgeInsets.symmetric(
        horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(text, style: TextStyle(color: Colors.grey)),
          ),
          Icon(Icons.remove_red_eye_sharp, color: Colors.white, size: 20),
        ],
      ),
    );
  }
}
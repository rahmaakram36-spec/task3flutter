import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(appBar: AppBar(backgroundColor: const Color.fromARGB(237, 255, 255, 255),),
        backgroundColor:  const Color.fromARGB(237, 255, 255, 255),
        body: Column(
          children: [
            Expanded(
              child: Transform.translate(
                offset: Offset(-150, 0),
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/Black-Car-PNG-Isolated-Pic.png'),
                      fit: BoxFit.contain, 
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
                children: [ SizedBox(height: 15),
                  Text(
                    "Rent Premium Cars\nAnytime... Anywhere",
                    style: TextStyle(color: Colors.black, fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Premium And Prestige Cars Daily Rental...\nChoose From Economy to Luxury All At The Best Price",
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 40,
                    width: 350,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.black,
                      ),
                      child: Text("Continue", style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700)
                        ,),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
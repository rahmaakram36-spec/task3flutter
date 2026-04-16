import 'package:flutter/material.dart';

void main(){
  runApp( MyApp());
}
class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp( debugShowCheckedModeBanner: false,
      home: Home()
      );
      }
      }
      class Home extends StatelessWidget {
        @override
        Widget build(BuildContext context) {
          return Scaffold( backgroundColor: const Color.fromARGB(253, 255, 255, 255),
            body: SafeArea(child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Header(),
                  SizedBox(height: 20,),
                  searchBar(),
                  SizedBox(height: 20,),
                  Filters(),
                  SizedBox(height: 20,),
                  title(),
                  SizedBox(height: 20,),
                  cardisplay(),
                  SizedBox(height: 20,),
                  cardisplaytwo(),
                ],
              )
              )
              )
          );
        }
      }
      class Header extends StatelessWidget{
        @override
        Widget build(BuildContext context) {
          return Row(
            children: [
              CircleAvatar(backgroundImage: AssetImage('assets/OIP.jpg')
              ),
              SizedBox(width: 15),
              Column(
                children: [
                Text("Walid Mabrouk", style: TextStyle(color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold),),
                Text("Kia Cerato", style: TextStyle(color: const Color.fromARGB(255, 61, 60, 60),
                fontSize: 15,
                fontWeight: FontWeight.normal),)
              ],), Spacer(),
               Icon(Icons.settings, color: Colors.black,size: 20)
            ],
          ); 
        }
      }
class searchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: BoxBorder.all(color: Colors.black)
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: const Color.fromARGB(255, 61, 60, 60)),
                SizedBox(width: 10),
                Text(
                  "Search",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 61, 60, 60),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 10),
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.black,
          child: Icon(Icons.tune_rounded, color: Colors.white),
        ),
      ],
    );
  }
}

class Filters extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.black,
          child: Text(
            "All",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(width: 40),

        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Image.asset('assets/3d-hyundai-silver-logo-png-wh9n.jpg')
          ),
        ),
        SizedBox(width: 40),

        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Image.asset('assets/honda-logo-transparent-16.png'),
          ),
        ),
        SizedBox(width: 40),

        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Image.asset('assets/Mazda-Logo-PNG-File.png'),
          ),
        ), SizedBox(width: 40),
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Image.asset('assets/Kia-Logo-Transparent-Free-PNG.png'),
          ),
        ), 
      ],
    );
  }
}

class title extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [Text("Popular results", style: TextStyle(
      fontSize: 20,
      color: Colors.black,
      fontWeight: FontWeight.bold
    ),) ,Text("See all", style: TextStyle(
      color: const Color.fromARGB(255, 61, 60, 60),
      fontSize: 16
    ),)
    ],
    );
  }
}

class cardisplay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(top: 10),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [ Color.fromARGB(255, 3, 24, 41), 
              Color.fromARGB(115, 34, 33, 33)],
            ), 
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                "Mercedes Benz S-Class",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text("Luxury sedan",
                  style: TextStyle(color: Colors.white70)),
              SizedBox(height: 10),
              Text("\$110/day",
                  style: TextStyle(color: Colors.white)),
            ],
          ),
        ),

        Positioned(
          top: 30,
          right: 10,
          child: Image.asset(
            'assets/Mercedes-Benz-PNG-Picture.png', 
            width: 180,
          ),
        ),
      ],
    );
  }
}

class cardisplaytwo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(top: 10),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 3, 24, 41), 
              Color.fromARGB(115, 34, 33, 33)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                "Hyundai Sonata",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text("A stylish sedan",
                  style: TextStyle(color: Colors.white70)),
              SizedBox(height: 10),
              Text("\$90/day",
                  style: TextStyle(color: Colors.white)),
            ],
          ),
        ),

        Positioned(
          top: 28,
          right: 10,
          child: Image.asset(
            'assets/hyundai_PNG11217.png', 
            width: 180,
          ),
        ),
      ],
    );
  }
}
//change some of the logos that are messed up later
//ad a sonata pic without a background
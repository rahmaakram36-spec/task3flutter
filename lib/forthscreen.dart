import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              carcontainer(),
              Divider(thickness: 0.5, color: Colors.black12),
              SizedBox(height: 10),
              title(),
              SizedBox(height: 10),
              firstrow(),
              SizedBox(height: 10),
              secondrow(),
              SizedBox(height: 10),
              Divider(thickness: 0.5, color: Colors.black12),
              SizedBox(height: 10),
              sponser(),
              SizedBox(height: 10),
              Divider(thickness: 0.5, color: Colors.black12),
              details(),
              SizedBox(height: 10),
              timing(),
              Divider(thickness: 0.5, color: Colors.black12),
              SizedBox(height: 10),
              button(),
            ],
          ),
        ),
      ),
    );
  }
}

class carcontainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: Colors.white),
      child: Image.asset('assets/nissan_PNG45.png', fit: BoxFit.contain),
    );
  }
}

class title extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text(
      "Nissan GTR",
      style: TextStyle(
          fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
    );
  }
}

class firstrow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        carinfo(Icons.garage_sharp, "Large"),
        carinfo(Icons.chair_alt_sharp, "5 seats"),
        carinfo(Icons.shopping_bag_outlined, "3-4 Suitcases"),
      ],
    );
  }
}

class secondrow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        carinfo(Icons.door_front_door, "4 doors"),
        carinfo(Icons.settings_accessibility_sharp, "Automatic"),
        carinfo(Icons.gas_meter_rounded, "Gasoline"),
      ],
    );
  }
}

Widget carinfo(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon, color: Colors.black, size: 17),
      SizedBox(width: 5),
      Text(
        text,
        style: TextStyle(color: Colors.black, fontSize: 15),
      ),
    ],
  );
}

class sponser extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 30,
          foregroundColor: Colors.black,
          backgroundColor: Colors.white,
          child: Image.asset('assets/avistrans.png'),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Avis",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 20)),
              SizedBox(height: 4),
              Text("Rental provider",
                  style: TextStyle(fontSize: 15, color: Color.fromARGB(255, 80, 78, 78))),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                Icon(Icons.star, color: Colors.yellow, size: 20),
                SizedBox(width: 4),
                Text("4.8 / 5.0",
                    style: TextStyle(fontSize: 18, color: Colors.black)),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Text("12,067 reviews",
                    style: TextStyle(fontSize: 14, color: Color.fromARGB(255, 80, 78, 78))),
                SizedBox(width: 3),
                Icon(Icons.arrow_forward_ios_outlined,
                    color: Color.fromARGB(255, 80, 78, 78), size: 14),
              ],
            )
          ],
        )
      ],
    );
  }
}
class details extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Text("Pick-up & Drop-off info", style: TextStyle(fontSize: 20,
    fontWeight: FontWeight.bold, 
    color: Colors.black),);
  }}

class timing extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
      Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Pick-up date", style: TextStyle(color: Color.fromARGB(255, 80, 78, 78), fontSize: 12),),SizedBox(height: 5),
          Text("Mon, Apr 4", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),),SizedBox(height: 5),
          Text("12:00 PM", style: TextStyle(color: Color.fromARGB(255, 80, 78, 78), fontSize: 15),),
        ],),
        Column(crossAxisAlignment: CrossAxisAlignment.center,
          children: [Text("5 Days", style: TextStyle(color: Color.fromARGB(255, 80, 78, 78), fontSize: 15),),SizedBox(height: 5),
          Icon(Icons.car_crash_sharp, size: 25,color: Colors.black,)
        ],), Column(crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text("Drop-off date", style: TextStyle(color: Color.fromARGB(255, 80, 78, 78), fontSize: 12),),SizedBox(height: 5),
          Text("Sun, Apr 9", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),),SizedBox(height: 5),
          Text("9:00 PM", style: TextStyle(color: const Color.fromARGB(255, 80, 78, 78), fontSize: 15),),
        ],),
      ],);
    
  }}
class button extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Center(child: Container(width: 250,
    height: 50,
      decoration: BoxDecoration(
      color: Colors.black,
      borderRadius: BorderRadius.circular(30)
    ), child: Center(child:  Text("Continue", style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 20
    ),),
    ) 
    ));
    }}
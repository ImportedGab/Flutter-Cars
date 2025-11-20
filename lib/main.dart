import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: "Carss",
    home: Container(
      color: const Color.fromARGB(255, 214, 182, 84),
      child: Scaffold(
        backgroundColor: Color.fromARGB(2, 255, 0, 0),
        appBar: AppBar(
          title: Text('Gab Cars'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              child: SingleChildScrollView(
                child: Column( // Card Conatiner 
                  children: [
                    LandRover110(),
                    SizedBox(height: 20,),
                    LandRover110()
                  ],
                ),
              ),
            ),
          ),
      ),
    ),
  )
  )
  );

}


class LandRover110 extends StatelessWidget {
  const LandRover110({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.6,
      child: Card(
        child: Column(
          children: [
            // Image Container
            Container( 
              width: MediaQuery.of(context).size.width * 0.9,
              height: MediaQuery.of(context).size.height * 0.4,
              margin: EdgeInsets.only(bottom: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10)
                ),
                child: Image.asset(
                  'assets/defender_110.jpg',
                  fit: BoxFit.cover,
                  )
              ),
            ),
            // Text Area -- Range Rover Defender 110 / (2025)

            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    'Land Rover',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.07,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Row(
                    children: [
                      Text('Range Rover Defender 110',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.05, 
                        fontWeight: FontWeight.bold),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 12),
                        child: Text('(2025)',
                        style: 
                        TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.025, ),
                          ),
                      )
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 18,
                right: 18,
                top: 20),
              child: Text('A rugged, iconic 4x4 built for adventure. The Defender 110 offers spacious seating, durable design, and exceptional off-road capability. Perfect for exploration with modern comfort and classic Land Rover toughness.',
              style: TextStyle(
                fontWeight: FontWeight.w300
              )
              ),
            ),
          ], // End of Children [ ]
        ),
      ),
    );
  }
}


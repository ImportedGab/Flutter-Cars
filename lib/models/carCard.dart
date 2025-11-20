import 'package:flutter/material.dart';

class Carcard extends StatelessWidget {
  final String imagePath;
  final String carName;
  final String carBrand;
  final String year;
  final String description;

  const Carcard({
    super.key,
    required this.imagePath,
    required this.carName,
    required this.carBrand,
    required this.year,
    required this.description,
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
                  imagePath,
                  fit: BoxFit.cover,
                  )
              ),
            ),
            // Text Area
            
            Row(  // Car Brands
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    carBrand,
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
                      Text(carName,
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.05, 
                        fontWeight: FontWeight.bold),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 12),
                        child: Text('($year)',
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
              child: Text(description,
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



// ignore_for_file: prefer_const_constructors_in_immutables



import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:runaway/features/Categories/widgts/modelItem.dart';
   // عدّل المسار حسب مشروعك

class Categories extends StatelessWidget {
   final String categorie;
   String modelImage;
  final String price;
  
  
  

  final List<String> models = [
    "Media/image1.png",
    "Media/image2.png",
    "Media/image3.png",
    "Media/image4.png",
  ];

  final List<String> prices = ["900", "1350", "975", "1500", "1420", "875"];

  late final List<String> products;

  Categories({super.key,
  required this.categorie,
   required this.modelImage,
  
  required this.price
  }) {
    products = List.generate(6, (index) => models[index % models.length]);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, size: 30),
        ),
        title: Text(
          "Men-Categorie",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 6,
            mainAxisSpacing: 6,
            childAspectRatio: 0.48,
          ),
          itemBuilder: (context, index) {
            return ModelItem(
              categorie: categorie,
              screenWidth: screenWidth,
              modelImage: products[index],
              price: "${prices[index]}\$",
            );
          },
        ),
      ),
    );
  }
}
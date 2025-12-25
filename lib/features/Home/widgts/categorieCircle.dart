
// ignore_for_file: prefer_const_constructors_in_immutables


import 'package:flutter/material.dart';
import 'package:runaway/features/Categories/View/Categories.dart';



class categorieCircle extends StatelessWidget {
  final String categorie;
  final String image;
  final String price;

  
   categorieCircle({
    super.key,
    required this.categorie,
    required this.image,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (){

            Navigator.push(context, MaterialPageRoute(builder: (context)=>Categories(
              price: price,
              modelImage: image,

              categorie: categorie,)));


          },
          child: SizedBox(
               height: 60,width: 60,
                child: CircleAvatar(
          backgroundColor: Colors.grey[200],
          child: Image.asset(image),
                ),
              ),
        ),
    Text(categorie,
    style: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 12),)
      ],
    );
  }
}
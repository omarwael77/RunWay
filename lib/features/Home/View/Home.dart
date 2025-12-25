// ignore_for_file: prefer_const_constructors_in_immutables, annotate_overrides, override_on_non_overriding_member

import 'package:flutter/material.dart';


import 'package:runaway/features/Home/widgts/categorieCircle.dart';



class Home extends StatefulWidget {
  

  

   
   Home({super.key,
  
   
   
   });
   

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override




  List<String> categories=["women","men","Kids","Deals"];

   List<String> images=[
    "Media/women.png",
   "Media/men.png",
   "Media/Kids.png",
   "Media/Deals.png"
   ];

  Widget build(BuildContext context) {
      double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(

      backgroundColor: Colors.white,
      appBar: AppBar(
         backgroundColor: Colors.white,

         leading: Icon(Icons.menu,
         size: 27,color: Colors.black,),

         title: Text("Runway",style: TextStyle(
          fontSize: 28,fontWeight: FontWeight.bold,
          
         ),),
         centerTitle: true,

         actions: [
          Padding(
            padding: const EdgeInsets.only
            (right: 8.0),
            child: Icon(Icons.notifications,
            size: 27,color: Colors.black,),
          )
         ],
      ),


      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              width: screenWidth,
              height: screenHeight*0.75,
              decoration: BoxDecoration(
                color: Colors.white,
                image: DecorationImage(
                  image: AssetImage("Media/mainn.png")
                )
              ), 
            ),
            Padding(
              padding: const EdgeInsets.only
              (left: 12),
              child: Text("Categories",style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold
              ),
              ),
            ),


            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemBuilder: (context ,index){
                  return categorieCircle(
                    price: "s",
                    
                    categorie: categories[index],
                    image: images[index],
                  );
              
              }, separatorBuilder: (context, index) =>  SizedBox(width: 30),
              ),
            ) ,

            
            
          ],
        ),
      ),



    );
  }
}


// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runaway/features/Details/widgts/elevatedModel.dart';
import 'package:runaway/features/Home/View/Home.dart';
import 'package:runaway/features/auth/Cubit/CheckCubit.dart';
import 'package:runaway/features/auth/screens/sgin.dart';

import 'package:runaway/features/auth/widghs/textfield_Model.dart';

class Login extends StatelessWidget {
  
   Login({super.key});

  

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (_) => CheckCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: screenHeight * 0.05),

                Image.asset("Media/Logo.png"),

                Text(
                  "Your Way To Fashion",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                SizedBox(height: screenHeight * 0.09),


                


                SizedBox(height: screenHeight * 0.025),

                textfeild_Model(
                  hint: "Email",
                 obsac: false),

                SizedBox(height: screenHeight * 0.025),


                textfeild_Model(
                  hint: "Password", obsac: true),


               
                  
                  
                SizedBox(height: screenHeight * 0.03),

                /// ✅ Checkbox + Text
                

                SizedBox(height: screenHeight * 0.075),

                /// ✅ Button
                
            
          SizedBox(
            width: screenWidth,
            height: screenHeight * 0.064,
            child: elevatedModel(screenWidth: screenWidth, screenHeight: screenHeight,
             title: "Login", onPresed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Home(
                
                
              )));
             }),
          )  ,                   

                SizedBox(height: 10),

                TextButton(
                  onPressed: () {
                     Navigator.push(context, MaterialPageRoute(
                    builder:(context)=>Sgin()));

                    
                  },
                  child: Text(
                    "Create Account?Sgin-Up",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

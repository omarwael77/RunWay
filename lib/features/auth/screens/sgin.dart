// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runaway/features/Home/View/Home.dart';
import 'package:runaway/features/auth/Cubit/CheckCubit.dart';
import 'package:runaway/features/auth/screens/login.dart';

import 'package:runaway/features/auth/widghs/textfield_Model.dart';

class Sgin extends StatelessWidget {
   Sgin({super.key});

 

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
                 SizedBox(height: screenHeight * 0.01),

                Image.asset("Media/Logo.png"),

                Text(
                  "Your Way To Fashion",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                SizedBox(height: screenHeight * 0.05),


                textfeild_Model(
                  hint: "Name",
                 obsac: false),


                SizedBox(height: screenHeight * 0.025),

                textfeild_Model(
                  hint: "Email",
                 obsac: false),

                SizedBox(height: screenHeight * 0.025),


                textfeild_Model(
                  hint: "Password", obsac: true),


                SizedBox(height: screenHeight * 0.025),

                textfeild_Model(
                  hint: "Confirm Password", obsac: true)
                  
                  ,
                SizedBox(height: screenHeight * 0.03),

                /// ✅ Checkbox + Text
                Row(
                   crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    BlocBuilder<CheckCubit, bool>(
                      builder: (context, checked) {
                        return Checkbox(
                          value: checked,
                          onChanged: (_) =>
                              context.read<CheckCubit>().toggle(),
                          activeColor: Colors.teal,
                          checkColor: Colors.black,
                          side: BorderSide(
                            color: Colors.black,
                            width: 2),
                        );
                      },
                    ),

                    BlocBuilder<CheckCubit, bool>(
                      builder: (context, checked) {
                        return Expanded(
                          child: Text(
                     "I Read The TermsAnd Accept it",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              decoration: checked
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                SizedBox(height: screenHeight * 0.05),

                /// ✅ Button
                BlocBuilder<CheckCubit, bool>(
                  builder: (context, checked) {
                    return Padding(
                      padding: const EdgeInsets.
                      symmetric(horizontal: 10),
                      child: SizedBox(
                        width: screenWidth,
                        height: screenHeight * 0.064,
                        child: ElevatedButton(
                          onPressed: checked ? () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Home(
                               
                            )));
                          } : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                checked ? Colors.black
                                 : Colors.grey,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(
                            "Sign-Up",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 10),

                TextButton(
                  onPressed: () {
                   Navigator.push(context, MaterialPageRoute(
                    builder:(context)=>Login()));

                  },
                  child: Text(
                    "Have an Account? Login",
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

// ignore_for_file: depend_on_referenced_packages, camel_case_types
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runaway/features/Categories/Cubit/like_cbit.dart';
import 'package:runaway/features/Details/View/Deatils.dart';

class ModelItem extends StatelessWidget {
  final String modelImage;
  final String price;
  final double screenWidth;
  final String categorie;

  const ModelItem({
    super.key,
    required this.screenWidth,
    required this.modelImage,
    required this.price,
    required this.categorie,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Details(
               categorie :categorie ,
              
              modelImage: modelImage,
              price: price,
              
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
        ),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                modelImage,
                fit: BoxFit.contain,
              ),
            ),
            const Text(
              "Gray coat and white T-sh..",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    price,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
                BlocProvider(
                  create: (_) => LikeCubit(),
                  child: BlocBuilder<LikeCubit, bool>(
                    builder: (context, isLiked) {
                      return IconButton(
                        icon: Icon(
                          isLiked
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                          color: isLiked ? Colors.green : Colors.black,
                        ),
                        onPressed: () {
                          context.read<LikeCubit>()
                          .toggle();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
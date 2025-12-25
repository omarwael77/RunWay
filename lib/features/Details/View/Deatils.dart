import 'package:flutter/material.dart';
import 'package:runaway/features/Details/widgts/elevatedModel.dart';

class Details extends StatelessWidget {
  final String modelImage;
  final String price;
  final String categorie;

  const Details({
    super.key,
    required this.modelImage,
    required this.price,
    required this.categorie,
  });

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, size: 30),
        ),
        title: Text(
          "Men-Categorie",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.shopping_basket_rounded),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: screenWidth,
                height: 0.5,
                color: Colors.black26,
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Row(
                  children: [
                    Text(
                      "sort by",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(width: 8),
                    Image.asset(
                      "Media/Icons/updown.png",
                      width: 18,
                    ),
                    Spacer(),
                    Image.asset("Media/Icons/filter.png", width: 90),
                    SizedBox(width: 10),
                    Image.asset("Media/Icons/boxs.png", width: 34),
                    SizedBox(width: 10),
                    Image.asset("Media/Icons/perosn.png", width: 34),
                  ],
                ),
              ),
              Container(
                width: screenWidth,
                height: 0.5,
                color: Colors.black26,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Container(
                  width: screenWidth,
                  height: screenHeight * 0.7,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    border: Border.all(width: 1, color: Colors.grey),
                    image: DecorationImage(
                      image: AssetImage(modelImage),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: SizedBox(
                  width: screenWidth,
                  height: screenHeight * 0.06,
                  child: ElevatedButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) {
                          return DraggableScrollableSheet(
                            initialChildSize: 0.5,
                            minChildSize: 0.1,
                            maxChildSize: 0.8,
                            builder: (context, scrollController) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20)),
                                ),
                                padding: EdgeInsets.all(16),
                                child: ListView(
                                  controller: scrollController,
                                  children: [
                                    Center(
                                      child: Container(
                                        width: 40,
                                        height: 5,
                                        margin: EdgeInsets.only(bottom: 20),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[300],
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Classic Tailored Fit Men's Dress Shirt",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22),
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Text(
                                          price,
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 26),
                                        ),
                                        Spacer(),
                                        Icon(
                                          Icons.favorite_border_outlined,
                                          size: 35,
                                        ),
                                        SizedBox(width: 8),
                                        Text(
                                          "405",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 25),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 30),
                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 1, color: Colors.black12),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 12),
                                      child: IntrinsicHeight(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  "Sort Color",
                                                  style: TextStyle(                                    fontWeight:  FontWeight.bold,
                                                      fontSize: 16),
                                                ),
                                                SizedBox(width: 8),
                                                Image.asset(
                                                  "Media/Icons/updown.png",
                                                  width: 18,
                                                ),
                                              ],
                                            ),
                                            VerticalDivider(
                                              width: 20,
                                              thickness: 1,
                                              color: Colors.black12,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  "Sort Size",
                                                  style: TextStyle(
                                                fontWeight:
                                         FontWeight.bold,                                  fontSize: 16)                               ),
                                                SizedBox(width: 8),
                                                Image.asset(
                                                  "Media/Icons/updown.png",
                                                  width: 18,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30),
                                    SizedBox(
                                      width: double.infinity,
                                      height: 50,
                                      child: elevatedModel(
                                        screenWidth: screenWidth,
                                        screenHeight: screenHeight,
                                        title: "Add To Bag",
                                        onPresed: () {},
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white),
                    child: Text(
                      "More Details",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

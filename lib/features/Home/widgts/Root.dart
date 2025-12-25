import 'package:flutter/material.dart';



class CustomButtonVav extends StatelessWidget {
  final int currentIndex;       // الصفحة الحالية
  final Function(int) onTap;    // حدث الضغط

  CustomButtonVav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  // نفس الأيقونات بدون تغيير
  final List<IconData> _icons = [
    Icons.home,
    Icons.favorite,
     Icons.shopping_basket,
    Icons.person,
    
  ];

  // عنصر واحد نضيف وبسيط للأيقونة
  Widget _navItem(IconData icon, int index) {
    final bool isSelected = currentIndex == index;

    return InkWell(
      onTap: () => onTap(index),
      borderRadius: BorderRadius.circular(10),
      
        child: Icon(
          icon,
          size: 25,
          color: isSelected
              ? Colors.black
              : Colors.black
        ),
      
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    const Color customDarkGreen = Colors.white;

    return Container(
      decoration: BoxDecoration(
        
      
        color: customDarkGreen,
         borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey, width: 2),
        
        boxShadow: [
          BoxShadow(
            color: customDarkGreen.withOpacity(0.6),
            spreadRadius: 10,
            blurRadius: 10,
            offset: Offset(0, 10),
          ),
        ],
      ),

      height: screenHeight*0.08,
      width: screenWidth ,
      margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _navItem(_icons[0], 0),
          _navItem(_icons[1], 1),
           _navItem(_icons[2], 2),
          _navItem(_icons[3], 3),
        ],
      ),
    );
  }
}

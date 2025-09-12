import 'package:flutter/material.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/settings/finalList.dart';

class BotomBar extends StatelessWidget {
  const BotomBar({super.key, required this.currentIndex, required this.ontap});
  final int currentIndex;
  final ValueChanged<int> ontap;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: ontap,
      // ignore: deprecated_member_use
      selectedItemColor: Colors.black.withOpacity(0.7),
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: true,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      elevation: 0.2,
      unselectedLabelStyle: TextStyle(
        fontFamily: "Poppins",
        color: Colors.grey,
      ),
      selectedLabelStyle: TextStyle(
        fontFamily: "Poppins",
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
      items: List.generate(lightIcon.length, (index) {
        return BottomNavigationBarItem(
          icon: Icon(
            lightIcon[index],
            color: currentIndex == index ? Colors.deepPurple : Colors.grey,
          ),
          activeIcon: Icon(boldIcon[index], color: Colors.deepPurple),
          label: navbel[index],
        );
      }),
    );
  }
}

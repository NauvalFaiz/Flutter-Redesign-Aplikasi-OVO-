import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/Finance.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/HomePages.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/Imbox.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/Pay.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/akun.dart';

class Navbar extends StatefulWidget {
   Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int _currentIndex = 0;
  final List<Widget> _ListNavbar = [
    HomeOvo(),
    Finace(),
    Pay(),
    Imbox(),
    Akun(),
  ];

  void _Tap(int Index) {
    setState(() {
      _currentIndex = Index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _ListNavbar[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _Tap,
        
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Amicons.iconly_home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Amicons.vuesax_paypal_fill),
            label: "Pay",
          ),
          BottomNavigationBarItem(
            icon: Icon(Amicons.vuesax_scan_barcode_fill),
            label: "Pay",
          ),
          BottomNavigationBarItem(
            icon: Icon(Amicons.vuesax_notification_fill),
            label: "Imbox",
          ),
          BottomNavigationBarItem(
            icon: Icon(Amicons.vuesax_profile_circle_fill),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

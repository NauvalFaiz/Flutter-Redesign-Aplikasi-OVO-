import 'package:flutter/material.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/Finance.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/HomePages.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/Imbox.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/Pay.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/screens/akun.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/settings/finalBar.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int _currentIndex = 0;
  final List<Widget> _listNavbar = [
    HomeOvo(),
    Finace(),
    Pay(),
    Imbox(),
    Akun(),
  ];

  void _tap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _listNavbar[_currentIndex],
      bottomNavigationBar: BotomBar(currentIndex: _currentIndex, ontap: _tap),
    );
  }
}

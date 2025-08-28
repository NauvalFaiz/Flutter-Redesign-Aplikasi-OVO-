import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconly/iconly.dart';

class Content extends StatelessWidget {
  const Content({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: Colors.blue.withOpacity(0.1),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            border: Border(
              // ignore: deprecated_member_use
              left: BorderSide(color: Colors.blue.withOpacity(0.3), width: 1),
              // ignore: deprecated_member_use
              right: BorderSide(color: Colors.blue.withOpacity(0.3), width: 1),
              // ignore: deprecated_member_use
              top: BorderSide(color: Colors.blue.withOpacity(0.3), width: 1),
            ),
          ),
          padding: const EdgeInsets.only(
            left: 12,
            right: 12,
            top: 12,
            bottom: 20,
          ),
          margin: const EdgeInsets.only(bottom: 13),
          child: Row(
            children: [
              Icon(Icons.info, color: Colors.blue),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Top-up OVO via BCA sesering mungkin, raih OVO Points! grb.to/bca100jt",
                  style: TextStyle(color: Colors.blue[800], fontSize: 14),
                ),
              ),
            ],
          ),
        ),

        Positioned(
          top: 55,
          left: 0,
          right: 0,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, -1),
                  // ignore: deprecated_member_use
                  color: Colors.grey.withOpacity(0.5),
                  blurRadius: 5,
                ),
              ],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
            ),

            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 150,
                          width: double.infinity,
                          margin: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                // ignore: deprecated_member_use
                                color: Colors.grey.withOpacity(0.5),
                                offset: const Offset(-1, 5),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      "assets/Data.svg",
                                      height: 60,
                                      width: 60,
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      "Mau Bunga 5% Yuk, upgrade ke OVO \nNabung Mudah, Cepat, dan cuan!😽",
                                      style: TextStyle(
                                        fontFamily: "Pop",
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.3,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 20),
                              Padding(
                                padding: EdgeInsets.only(right: 20, left: 200),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 40,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          color: Colors.deepPurple,
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Cek OVO Nabung",
                                            style: TextStyle(
                                              fontFamily: "Pop",
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: data('Favorit')),
                              SizedBox(width: 8),
                              Expanded(child: data('Pilihan Lain')),
                              SizedBox(width: 8),
                              Expanded(child: data('Grab')),
                              SizedBox(width: 8),
                              Expanded(child: data('Finansial')),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 10,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  fore(
                                    IconlyBold.upload,
                                    Color.fromRGBO(103, 67, 192, 1),
                                    "Nabung by \nSuperbank",
                                    Color.fromRGBO(235, 231, 249, 1),
                                  ),
                                  SizedBox(width: 20),
                                  fore(
                                    IconlyBold.buy,
                                    Color.fromRGBO(95, 62, 176, 1),
                                    "Pinjaman",
                                    Color.fromRGBO(234, 230, 248, 1),
                                  ),
                                  SizedBox(width: 20),
                                  fore(
                                    IconlyBold.wallet,
                                    Color.fromRGBO(223, 116, 66, 1),
                                    "   Uang \nElektronik",
                                    Color.fromRGBO(252, 242, 231, 1),
                                  ),
                                  SizedBox(width: 20),
                                  fore(
                                    IconlyBold.calendar,
                                    Color.fromRGBO(235, 87, 137, 1),
                                    "Angsuran\n   Kredit",
                                    Color.fromRGBO(249, 222, 233, 1),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 15),
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  fore(
                                    Amicons.vuesax_mobile_fill,
                                    Color.fromRGBO(54, 107, 220, 1),
                                    "Pulsa/Paket\n      Data",
                                    Color.fromRGBO(232, 240, 253, 1),
                                  ),
                                  SizedBox(width: 20),
                                  fore(
                                    Amicons.vuesax_flash_fill_2,
                                    Color.fromRGBO(241, 173, 65, 1),
                                    "PLN",
                                    Color.fromRGBO(252, 245, 226, 1),
                                  ),
                                  SizedBox(width: 20),
                                  fore(
                                    Amicons.vuesax_drop_fill,
                                    Color.fromRGBO(104, 191, 247, 1),
                                    "Air PDAM",
                                    Color.fromRGBO(228, 245, 252, 1),
                                  ),
                                  SizedBox(width: 20),
                                  fore(
                                    Amicons.vuesax_monitor_fill,
                                    Color.fromRGBO(238, 143, 102, 1),
                                    "Internet &\n TV Kabel",
                                    Color.fromRGBO(249, 231, 222, 1),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Widget data(String label) {
  return ElevatedButton(
    onPressed: () {},
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.deepPurple,
      backgroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      elevation: 2,
      side: const BorderSide(color: Color.fromARGB(30, 104, 58, 183), width: 1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    child: Center(
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
    ),
  );
}

Widget fore(IconData icons, Color icon, String label, Color color) {
  return Column(
    children: [
      Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: color,
        ),
        child: Icon(icons, color: icon),
      ),
      SizedBox(height: 5),
      Text(label),
    ],
  );
}

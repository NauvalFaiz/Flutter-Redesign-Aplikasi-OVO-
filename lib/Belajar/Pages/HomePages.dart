import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconly/iconly.dart';
import 'package:r7_belajar_ngoding/Belajar/Pages/widgets/conten.dart'; 

class HomeOvo extends StatelessWidget {
  const HomeOvo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Stack(
        children: [
          // Background ungu di belakang
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.26,
              decoration: BoxDecoration(
                color: const Color.fromARGB(
                  147,
                  177,
                  109,
                  255,
                // ignore: deprecated_member_use
                ).withOpacity(0.3), // Perbaiki argb (ini contoh warna)
              ),
            ),
          ),
          // Konten utama
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Header OVO & Promo
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 60, right: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset("assets/OVO.svg", height: 15, width: 20),
                    Container(
                      height: 30,
                      width: 90,
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: Colors.white.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(IconlyBold.discount, color: Colors.deepPurple),
                          const SizedBox(width: 3),
                          Text(
                            "Promo",
                            style: TextStyle(
                              color: Colors.deepPurple,
                              fontFamily: "Pop",
                              fontWeight: FontWeight.w300,
                              letterSpacing: 0.2,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Kotak OVO Cash
              Container(
                height: 170,
                width: 350,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/image.png'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 15),
                      const Text(
                        "OVO Cash",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Row(
                        children: [
                          const Text(
                            "Total Saldo",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 12),
                            child: Icon(IconlyLight.hide, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            "Rp",
                            style: TextStyle(
                              fontFamily: "Pop",
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.2,
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 3),
                          const Text(
                            "100.000",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontFamily: "Pop",
                              letterSpacing: 0.2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 100),
                          Expanded(
                            child: Container(
                              height: 25,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.white,
                              ),
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 6),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                  
                                    children: [
                                      Container(
                                        height: 18,
                                        width: 18,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(9),
                                          color: Colors.deepPurple,
                                        ),
                                        child: const Center(
                                          child: Text(
                                            "P",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 2),
                                      const Text(
                                        "3.000 Points",
                                        style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold,color: Colors.purple),
                                      ),
                                      const SizedBox(width: 2),
                                      const Icon(
                                        IconlyLight.arrow_right_2,
                                        size: 11,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            loop("Top Up", Icons.add_circle),
                            loop("Transfer", IconlyBold.send),
                            loop("Tarik Tunai", IconlyBold.download),
                            loop("History", IconlyBold.document),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),
              const Content(),
            ],
          ),
        ],
      ),
    );
  }

Widget loop(String label, IconData data) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(data, color: Colors.white, size: 24),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
      ],
    );
  }
}

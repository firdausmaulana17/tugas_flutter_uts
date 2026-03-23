import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF003A66),
      body: SafeArea(
        child: Column(
          children: [
            //HEADER
            Container(
              color: Colors.white,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "BCA mobile",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A4C8B),
                      fontSize: 20,
                    ),
                  ),
                  Row(
                    children: const [
                      Icon(Icons.square, color: Colors.red),
                      SizedBox(width: 10),
                      Icon(Icons.exit_to_app, color: Color(0xFF0A4C8B)),
                    ],
                  ),
                ],
              ),
            ),
            //CONTENT
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 16),

                    //WELCOME
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Selamat Datang,\nMOH MAULANA FIRDAUS",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    //BANNER
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2A86C7), Color(0XFF64B5F6)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Text(
                          "Gebyar Hadiah BCA",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    //MENU GIRD
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 4,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        children: [
                          menuItem(Icons.menu_book, "m-Info"),
                          menuItem(Icons.compare_arrows, "m-Transfer"),
                          menuItem(Icons.payment, "m-Payment"),
                          menuItem(Icons.shopping_cart, "m-Commerce"),
                          menuItem(Icons.phone_android, "Cardless"),
                          menuItem(Icons.settings, "m-Admin"),
                          menuItem(Icons.keyboard, "BCA Keyboard"),
                          menuItem(Icons.credit_card, "Flazz"),
                          menuItem(Icons.card_giftcard, "BagiBagi"),
                          menuItem(Icons.shopping_bag, "Lifestyle"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      //BOTTOM NAVBAR
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0XFF0A4C8B),
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: "Transaksi",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: "QRIS"),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notifikasi",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Akun Saya"),
        ],
      ),
    );
  }

  Widget menuItem(IconData icon, String title) {
    return Column(
      children: [
        Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            color: const Color(0xFF0A4C8B),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(icon, color: Colors.white),
        ),

        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

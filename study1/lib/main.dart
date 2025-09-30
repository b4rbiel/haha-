import 'package:flutter/material.dart';

void main() {
  runApp(KedaiKopiApp());
}

class KedaiKopiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kedai Kopi Kita',
      theme: ThemeData(primarySwatch: Colors.brown),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Kopi {
  final String nama;
  final String gambar;

  Kopi(this.nama, this.gambar);
}

List<Kopi> daftarKopi = [
  Kopi('Espresso', 'https://i.imgur.com/bBzCGVZ.png'),
  Kopi('Cappuccino', 'https://i.imgur.com/fHyEMsl.png'),
  Kopi('Latte', 'https://i.imgur.com/qkdjLzB.png'),
  Kopi('Americano', 'https://i.imgur.com/4gX0jap.png'),
  Kopi('Mocha', 'https://i.imgur.com/sI4G9Gg.png'),
  Kopi('Macchiato', 'https://i.imgur.com/LDnbdTn.png'),
];

class HomePage extends StatelessWidget {
  int getCrossAxisCount(double width) {
    if (width < 600) return 2;       // Mobile
    if (width < 900) return 3;       // Tablet
    return 4;                        // Desktop
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kedai Kopi Kita'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int count = getCrossAxisCount(constraints.maxWidth);

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.count(
              crossAxisCount: count,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: daftarKopi.map((kopi) {
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(
                            kopi.gambar,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          kopi.nama,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

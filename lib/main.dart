import 'package:flutter/material.dart';

void main() => runApp(const RecipeApp());

class IceCream {
  final String name;
  final String image; // ที่อยู่ไฟล์รูป
  final String emoji; // แสดงแทนเมื่อยังไม่มีรูป
  const IceCream(this.name, this.image, this.emoji);
}

const menu = [
  IceCream('ไอติมกะทิ', 'assets/coconut.webp', '🥥'),
  IceCream('ไอติมสตรอว์เบอร์รี', 'assets/strawberry.webp', '🍓'),
  IceCream('ไอติมช็อกโกแลต', 'assets/chocolate.webp', '🍫'),
];

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Calculator',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.pink),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe Calculator'), centerTitle: true),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(4),
          itemCount: menu.length,
          itemBuilder: (context, index) => MenuCard(item: menu[index]),
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IceCream item;
  const MenuCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Image.asset(
              item.image,
              height: 120,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stack) => SizedBox(
                height: 120,
                child: Center(
                  child: Text(item.emoji, style: const TextStyle(fontSize: 72)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(item.name, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
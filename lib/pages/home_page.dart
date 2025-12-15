import 'package:flutter/material.dart';
import '../widgets/grid_item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> items = [
      {'img': 'assets/images/ami_1.jpg', 'title': 'Item 1'},
      {'img': 'assets/images/ami_2.jpg', 'title': 'Item 2'},
      {'img': 'assets/images/ami_3.jpg', 'title': 'Item 3'},
      {'img': 'assets/images/ami_4.jpg', 'title': 'Item 4'},
      {'img': 'assets/images/ami_5.jpg', 'title': 'Item 5'},
      {'img': 'assets/images/ami_6.jpg', 'title': 'Item 6'},
      {'img': 'assets/images/ami_7.jpg', 'title': 'Item 7'},
      {'img': 'assets/images/ami_8.jpg', 'title': 'Item 8'},
      {'img': 'assets/images/ami_9.jpg', 'title': 'Item 9'},
      {'img': 'assets/images/ami_10.jpg', 'title': 'Item 10'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid dengan Gambar'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(8),
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        children: items.map((item) {
          return GridItem(
            imagePath: item['img']!,
            title: item['title']!,
          );
        }).toList(),
      ),
    );
  }
}

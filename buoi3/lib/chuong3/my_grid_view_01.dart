import 'package:flutter/material.dart';

class MyGirdView01 extends StatefulWidget {
  const MyGirdView01({super.key});
  @override
  State<MyGirdView01> createState() => _MyGirdView01State();
}

class _MyGirdView01State extends State<MyGirdView01> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 234, 205, 18),
        title: const Text('GridView demo 01'),
      ),
      body: GridView.count(
        crossAxisCount: 4,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
        children: List.generate(20, (index) {
          return Card(
            child: Container(
              color: Colors.blue,
              child: Center(
                child: Text(
                  'Item $index',
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

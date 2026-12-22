import 'package:flutter/material.dart';

class MyListItem extends StatelessWidget {
  const MyListItem({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: Colors.yellow,
        borderRadius: BorderRadius.circular(10),
      ),
      height: 100,
      margin: const EdgeInsets.only(left: 10, right: 10, bottom: 5, top: 5),
    );
  }
}
// body: ListView(
// children: const <Widget>[
// MyListItem(),

// MyListItem(),
// MyListItem(),
// MyListItem(),
// MyListItem(),
// ],
// )
// // Hoặc
// body: ListView.builder(
// itemBuilder: (BuildContext context, int index) {
// return const MyListItem();
// },
// itemCount: 5,
// )

import 'package:flutter/material.dart';
class Header extends StatelessWidget {
  final String text1;
  const Header({
    super.key, required this.text1,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(text1,
            style:
            const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const Spacer(),
        const Text("See All",
            style: TextStyle(color: Colors.orange, fontSize: 14)),
        const Icon(Icons.arrow_right)
        // ListTile(title: Text("See All ",
        //     style: TextStyle(color: Colors.orange, fontSize: 14)),
        //     leading: Icon(Icons.arrow_right))
      ],
    );
  }
}
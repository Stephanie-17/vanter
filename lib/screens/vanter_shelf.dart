import 'package:flutter/material.dart';

class VanterShelf extends StatefulWidget {
  const new({super.key});

  @override
  State<VanterShelf> createState() => _VanterShelfState();
}

class _VanterShelfState extends State<VanterShelf> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Text("shelf"),);
  }
}

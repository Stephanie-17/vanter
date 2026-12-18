import 'package:flutter/material.dart';
import 'package:vanter/models/vanter_app_models.dart';

class NoteTabbarView extends StatelessWidget {
  final Vent vent;
  const new({super.key, required this.vent});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.grey),
      child: Text(vent.note!.body),
    );
  }
}

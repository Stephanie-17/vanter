import 'package:flutter/material.dart';
import 'package:vanter/models/vanter_app_models.dart';

class ReminderTabbarView extends StatelessWidget {
  final Vent vent;
  const new({super.key, required this.vent});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: vent.reminders!.map((reminder) {
        return Text(reminder.event);
      }).toList(),
    );
  }
}

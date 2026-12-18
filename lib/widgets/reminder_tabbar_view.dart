import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:vanter/app_colors.dart';
import 'package:vanter/models/vanter_app_models.dart';

class ReminderTabbarView extends StatelessWidget {
  final Vent vent;
  const new({super.key, required this.vent});
  String dayLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.year);
    final target = DateTime(date.year, date.month, date.day);
    final diff = target.difference(today).inDays;

    if (diff == 0) {
      return "Today";
    } else if (diff == 1) {
      return "Tomorrow";
    } else if (diff == -1) {
      return "Yesterday";
    }
    return DateFormat("EEEE dd MMMM").format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: vent.reminders!.map((reminder) {
        return Padding(
          padding: const EdgeInsets.only(top: 24.0),
          child: Card(
            shape: RoundedRectangleBorder(
              side: BorderSide(color: const Color.fromARGB(255, 198, 197, 195)),
              borderRadius: BorderRadiusGeometry.circular(15),
            ),
            color: Colors.grey.shade100,
            elevation: 2,
            shadowColor: Colors.grey.shade400,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: const Color.fromARGB(255, 209, 230, 186),
                    ),
                    child: Icon(Icons.calendar_today, color: AppColors.primary),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${dayLabel(reminder.dateToRemind)}, ${DateFormat("hh:mm a").format(reminder.dateToRemind)}",
                        style: GoogleFonts.plusJakartaSans(
                          color: const Color.fromARGB(255, 67, 106, 25),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        reminder.event,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

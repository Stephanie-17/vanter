import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:vanter/app_colors.dart';
import 'package:vanter/models/vanter_app_models.dart';

class NoteTabbarView extends StatelessWidget {
  final Vent vent;
  const new({super.key, required this.vent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 27.0),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: const Color.fromARGB(255, 219, 217, 214)),
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
        color: Color.fromARGB(255, 243, 243, 243),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                vent.note!.title,
                style: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 2),
              Text(
                DateFormat("dd MMMM • hh:mm a").format(vent.createdAt),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 5),
              Divider(),
              SizedBox(height: 5),
              Text(
                vent.note!.body,
                style: GoogleFonts.plusJakartaSans(color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vanter/app_colors.dart';
import 'package:vanter/models/vanter_app_models.dart';

class TodoTabbarView extends StatelessWidget {
  final Vent vent;
  const new({super.key, required this.vent});

  @override
  Widget build(BuildContext context) {
    //I just sepearated everything, find out why this page is not displaying
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 24),
      child: Column(
        children: vent.todos!.map((todo) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 20,
                    spreadRadius: 3,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(8),
                leading: Checkbox(
                  shape: RoundedRectangleBorder(
                  
                    borderRadius: BorderRadiusGeometry.circular(100),
                  ),

                  value: todo.isChecked,
                  onChanged: (value) {
                    //update the data and then setstate
                  },
                ),
               
                title: Text(
                  "Draft 3-bullet response to budget constraints email",
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.w400,
                    height: 1.7,
                  ),
                ),
                shape: RoundedRectangleBorder(
                 
                  borderRadius: BorderRadiusGeometry.circular(15),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

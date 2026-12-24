import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:vanter/providers/vanter_vent_service.dart';

class VanterShelf extends StatefulWidget {
  const new({super.key});

  @override
  State<VanterShelf> createState() => _VanterShelfState();
}

final vents = VanterVentService().getAllVents();

class _VanterShelfState extends State<VanterShelf> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "My Shelf",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Container(
                  padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.white,
                    boxShadow: [BoxShadow(blurRadius: 3, color: const Color.fromARGB(255, 207, 207, 207),)]
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today, color: const Color.fromARGB(255, 122, 122, 122),),
                      SizedBox(width: 10,),
                      Text("Today,  ${DateFormat("MMM d").format(DateTime.now())}  ", style: GoogleFonts.plusJakartaSans(color: const Color.fromARGB(255, 122, 122, 122), fontWeight: FontWeight.w500), ),
                    ],
                  ),
                )
              ],
            ),

            SizedBox(height: 5),
            Text(
              vents.length == 1
                  ? "${vents.length} vent"
                  : "${vents.length} vents",
              style: GoogleFonts.plusJakartaSans(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}

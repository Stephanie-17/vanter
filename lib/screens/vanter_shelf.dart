import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:vanter/app_colors.dart';
import 'package:vanter/providers/vanter_vent_service.dart';

class VanterShelf extends StatefulWidget {
  const new({super.key});

  @override
  State<VanterShelf> createState() => _VanterShelfState();
}

final vents = VanterVentService().getAllVents();
final todoCount = VanterVentService().getTodoCount();

class _VanterShelfState extends State<VanterShelf> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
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
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 3,
                        color: const Color.fromARGB(255, 207, 207, 207),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: const Color.fromARGB(255, 122, 122, 122),
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Today,  ${DateFormat("MMM d").format(DateTime.now())}  ",
                        style: GoogleFonts.plusJakartaSans(
                          color: const Color.fromARGB(255, 122, 122, 122),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 5),
            Text(
              vents.length == 1
                  ? "${vents.length} vent"
                  : "${vents.length} vents",
              style: GoogleFonts.plusJakartaSans(fontSize: 15),
            ),

            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 1,
                          color: const Color.fromARGB(255, 222, 221, 221),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(10),
                      child: Row(
                        children: [
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 214, 236, 190),
                              borderRadius: BorderRadius.circular(200),
                            ),
                            child: Icon(
                              Icons.task_alt,
                              color: AppColors.primary,
                              size: 30,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "$todoCount To-Dos",
                                style: GoogleFonts.plusJakartaSans(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                "See more details below",
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

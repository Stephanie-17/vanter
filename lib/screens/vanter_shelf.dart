import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:vanter/app_colors.dart';
import 'package:vanter/models/vanter_app_models.dart';
import 'package:vanter/providers/vanter_vent_service.dart';
import 'package:vanter/screens/vanter_chat_screen.dart';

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
      body: SingleChildScrollView(
        child: Padding(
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
              

              SizedBox(height: 10),
             
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.circle, color: AppColors.primary, size: 10),
                      SizedBox(width: 10),
                      Text(
                        "Your Vents",
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  Text(
                vents.length == 1
                    ? "${vents.length} vent"
                    : "${vents.length} vents",
                style: GoogleFonts.plusJakartaSans(fontSize: 15),
              ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                spacing: 20,
                children: vents.map((vent) {
                  return ListTile(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => VanterChatScreen(ventResponse: Future.value(vent)),)),
                    tileColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    titleAlignment: ListTileTitleAlignment.center,
                    trailing: Icon(Icons.arrow_forward_ios),
                    leading: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 209, 228, 188),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.forum, color: AppColors.primary),
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat("MMM d, hh:mm a").format(vent.createdAt),
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.grey.shade700,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          vent.title,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                    subtitle: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.fromLTRB(7, 1, 7, 2),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            vent.todos!.length > 1
                                ? "${vent.todos?.length}Todos"
                                : "${vent.todos?.length} Todo",
                            style: GoogleFonts.plusJakartaSans(
                              color: const Color.fromARGB(221, 84, 84, 84),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.fromLTRB(7, 1, 7, 2),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            vent.reminders!.length > 1
                                ? "${vent.reminders?.length} Reminders"
                                : "${vent.reminders?.length} Reminder",
                            style: GoogleFonts.plusJakartaSans(
                              color: const Color.fromARGB(221, 84, 84, 84),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.fromLTRB(7, 1, 7, 2),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            "1 Note",
                            style: GoogleFonts.plusJakartaSans(
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:animated_segmented_tab_control/animated_segmented_tab_control.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:vanter/app_colors.dart';
import 'package:vanter/models/vanter_app_models.dart';
import 'package:vanter/widgets/count_badge.dart';
import 'package:vanter/widgets/note_tabbar_view.dart';
import 'package:vanter/widgets/reminder_tabbar_view.dart';
import 'package:vanter/widgets/todo_tabbar_view.dart';

class VanterChatScreen extends StatefulWidget {
  final Future<Vent> ventResponse;
  const new({super.key, required this.ventResponse});

  @override
  State<VanterChatScreen> createState() => _VanterChatScreenState();
}

const selectedTextColor = Colors.white;

class _VanterChatScreenState extends State<VanterChatScreen> {
  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodyMedium;
    final selectedTextStyle = textStyle?.copyWith(
      fontWeight: FontWeight.w700,
      fontSize: 14,
    );
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back), onPressed: () {
          Navigator.pop(context);
        },),
        title: FutureBuilder(
          future: widget.ventResponse,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: LinearProgressIndicator());
            }

            if (snapshot.hasError) {
              return Text("Unable to get date");
            }
            if (snapshot.hasData) {
              final vent = snapshot.data!;
              return Row(
                children: [
                  SizedBox(width: 37),
                  Text(
                    DateFormat("EEEE dd MMMM  •  hh:mm a")
                        .format(vent.createdAt),
                    style: GoogleFonts.plusJakartaSans(fontSize: 12),
                  ),
                ],
              );
            }

            return Text("Unable to get date");
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: FutureBuilder(
            future: widget.ventResponse,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    "There was an issue, please try again later ${snapshot.error}",
                  ),
                );
              }

              if (snapshot.hasData) {
                final vent = snapshot.data!;

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        vent.title,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 3),
                      Divider(),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Icon(Icons.checklist),
                          SizedBox(width: 12),
                          Text(
                            "Extracted Items",
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 12),

                      DefaultTabController(
                        length: 3,
                        child: Column(
                          children: [
                            SegmentedTabControl(
                              height: 40,
                              textStyle: textStyle,
                              selectedTextStyle: selectedTextStyle,
                              tabTextColor: Colors.black45,
                              indicatorDecoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(23),
                              ),
                              barDecoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(23),
                              ),
                              tabs: [
                                SegmentTab(
                                  label: "",
                                  labelBuilder: (context, color) {
                                    bool isSelected =
                                        color == selectedTextColor;
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "To-Dos",
                                          style: GoogleFonts.plusJakartaSans(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        CountBadge(
                                          isSelected: isSelected,
                                          count: (vent.todos ?? []).length,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                SegmentTab(
                                  label: "Reminders",
                                  labelBuilder: (context, color) {
                                    bool isSelected =
                                        color == selectedTextColor;
                                    return Row(
                                      mainAxisAlignment: .center,
                                      children: [
                                        Text(
                                          "Reminders",
                                          style: GoogleFonts.plusJakartaSans(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        CountBadge(
                                          isSelected: isSelected,
                                          count: (vent.reminders ?? []).length,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                SegmentTab(label: "Notes"),
                              ],
                            ),
                            SizedBox(
                              height: 400,
                              child: TabBarView(
                                children: [
                                  TodoTabbarView(vent: vent),
                                  ReminderTabbarView(vent: vent),
                                  NoteTabbarView(vent: vent),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 26,),
                      ExpansionTile(
                        tilePadding: EdgeInsets.all(10),
                        childrenPadding: EdgeInsets.all(15),
                        collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),
                        initiallyExpanded: true,
                        title: Text(
                          "Original Transcript",
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        leading: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: const Color.fromARGB(255, 209, 230, 186),
                          ),
                          child: Icon(Icons.mic_none, color: AppColors.primary),
                        ),
                        backgroundColor: Colors.white,
                        collapsedBackgroundColor:  Color.fromARGB(255, 241, 241, 241),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(15),
                          side: BorderSide(color: const Color.fromARGB(255, 234, 227, 216))
                        ),
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              children: [
                                SizedBox(
                                 
                                  child: VerticalDivider(color: Colors.grey.shade400, thickness: 3, width: 20, )),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    vent.rawTranscript,
                                    textWidthBasis: TextWidthBasis.parent,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }

              return Text("No data available");
            },
          ),
        ),
      ),
    );
  }
}

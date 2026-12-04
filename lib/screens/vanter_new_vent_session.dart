import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:manual_speech_to_text/manual_speech_to_text.dart';
import 'package:vanter/constants/ai_prompt.dart';
import 'package:vanter/constants/ai_scheme.dart';
// import 'package:speech_to_text/speech_recognition_result.dart';
// import 'package:speech_to_text/speech_to_text.dart';
import 'package:vanter/services/ai_service.dart';

class VanterNewVentSession extends StatefulWidget {
  const VanterNewVentSession({super.key});

  @override
  State<VanterNewVentSession> createState() => _VanterNewVentSessionState();
}

class _VanterNewVentSessionState extends State<VanterNewVentSession> {
  late ManualSttController _controller;
  String _finalRecognizedText = '';
  ManualSttState _currentState = ManualSttState.stopped;
  double _soundLevel = 0.0;
  @override
  void initState() {
    super.initState();
    _controller = ManualSttController(context);
    _setupController();
  }

  void _setupController() {
    _controller.listen(
      onListeningStateChanged: (state) {
        setState(() => _currentState = state);
      },
      onListeningTextChanged: (recognizedText) {
        setState(() => _finalRecognizedText = recognizedText);
      },
      onSoundLevelChanged: (level) {
        setState(() => _soundLevel = level);
      },
    );
  }

  void processWithAi(String userInput) async {
    final String prompt = geminiPrompt;

    final Map<String, dynamic> schema = geminiSchema;
    final gemini = GeminiService(
      apiKey: const String.fromEnvironment('GEMINI_API_KEY'),
      model: "gemini-4-hydrogen",
    );

    final result = await gemini.generateResponse(
      userInput: userInput,
      prompt: prompt,
      schema: schema,
    );

    print(result["summary"]);
    print(result["priority"]);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Text(
                      "Tap to vent your thoughts... ",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 27,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Speak freely. We'll turn your ramble into structure.",
                      style: GoogleFonts.plusJakartaSans(fontSize: 16),
                    ),
                    Text('level: $_soundLevel'),
                    SizedBox(height: 50),
                    AnimatedContainer(
                      duration: Durations.extralong4,
                      child: IconButton.filled(
                        onPressed: () {
                          _currentState == ManualSttState.stopped
                              ? _controller.startStt()
                              : _controller.stopStt();
                        },
                        icon: Icon(
                          _currentState == ManualSttState.stopped ||
                                  _currentState == ManualSttState.paused
                              ? Icons.mic_off
                              : Icons.mic,
                        ),
                        iconSize: 88,
                        padding: EdgeInsets.all(20),
                      ),
                    ),
                  ],
                ),
              ),

              Align(
                alignment: AlignmentGeometry.bottomCenter,

                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(20),
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5)],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "LIVE TRANSCRIPTION",
                        style: GoogleFonts.plusJakartaSans(
                          fontWeight: FontWeight.w700,
                          color: const Color.fromARGB(255, 107, 107, 107),
                        ),
                      ),
                      SizedBox(height: 15),
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: const Color.fromARGB(255, 241, 240, 240),
                        ),
                        child: Text(
                          '$_finalRecognizedText I need to buy coffee tomorrow, call mum at 5, and I am worried about the launch.',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.black,
                            fontStyle: FontStyle.italic,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      FilledButton(
                        onPressed: () {
                          processWithAi(
                            "Okay so um, I need to, wait, first the landlord, no, my sister's birthday is on the 15th, and I haven't bought anything, and honestly I'm stressed. Plus, I need to buy coffee tomorrow, call mum at 5, and I am worried about the launch.",
                          );
                        },
                        child: Row(
                          mainAxisAlignment: .center,
                          children: [
                            Icon(Icons.auto_awesome),
                            SizedBox(width: 10),
                            Text("Process with AI"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:my_apps/header_widget.dart';
import 'package:my_apps/chip_widget.dart';
import 'package:my_apps/quest_widget.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Adventure Guild"),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderWidget(name: "Ica", role: "warior", level: 111),
            SizedBox(height: 8),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChipWidget(
                    icon: Icons.favorite,
                    label: "HP",
                    value: "999",
                    backgroundColor: Colors.red,
                    borderColor: Colors.redAccent,
                  ),
                  SizedBox(width: 12),
                  ChipWidget(
                    icon: Icons.shield,
                    label: "DEF",
                    value: "100",
                    backgroundColor: Colors.blue,
                    borderColor: Colors.blueAccent,
                  ),
                  SizedBox(width: 12),
                  ChipWidget(
                    icon: Icons.water_drop,
                    label: "DMG",
                    value: "999",
                    backgroundColor: Colors.yellow,
                    borderColor: Colors.yellowAccent,
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Today's Quests",
              style: TextStyle(fontWeight: .bold, fontSize: 16),
            ),
            QuestWidget(),
          ],
        ),
      ),
    );
  }
}

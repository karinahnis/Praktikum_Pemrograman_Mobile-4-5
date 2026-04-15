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
    // Data Quest yang terorganisir dalam list
    final List<Map<String, String>> quests = [
      {"title": "Kalahkan 3 Goblin", "reward": "+20 MBG"},
      {"title": "Ambil 2 Potion", "reward": "+10 MBG"},
      {"title": "Latihan di arena", "reward": "+15 MBG"},
    ];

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
            HeaderWidget(name: "Ica", role: "warrior", level: 111),
            SizedBox(height: 16),

            // Bagian ChipWidget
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

            // Bagian QuestWidget
            const Text(
              "Today's Quests",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Menampilkan QuestWidget secara dinamis berdasarkan data dalam list
            Column(
              children: quests.map((quest) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: QuestWidget(
                    title: quest["title"]!,
                    reward: quest["reward"]!,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

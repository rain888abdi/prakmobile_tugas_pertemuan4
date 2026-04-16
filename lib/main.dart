import 'package:flutter/material.dart';
import 'chip_widget.dart';
import 'data/quest_data.dart';
import 'header_widget.dart';
import 'pages/login_pages.dart';
import 'quest_widget.dart';
import 'widgets/header_quest.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pertemuan 4',
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/': (context) => const HomePage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adventure Guild')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderWidget(
              name: 'Raina',
              role: 'Mage',
              level: 999,
              rank: 'A',
            ),
            const SizedBox(height: 12),
            const SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChipWidget(
                    icon: Icons.favorite,
                    label: 'HP',
                    value: 999,
                    backgroundColor: Colors.red,
                    borderColor: Colors.redAccent,
                  ),
                  SizedBox(width: 8),
                  ChipWidget(
                    icon: Icons.shield,
                    label: 'DEF',
                    value: 100,
                    backgroundColor: Colors.blue,
                    borderColor: Colors.blueAccent,
                  ),
                  SizedBox(width: 8),
                  ChipWidget(
                    icon: Icons.auto_awesome,
                    label: 'DMG',
                    value: 999,
                    backgroundColor: Colors.orange,
                    borderColor: Colors.deepOrange,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const HeaderQuest(
              title: "Today's Quests",
              subtitle: 'Daftar quest diambil dari file data terpisah',
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: questList.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return QuestWidget(quest: questList[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

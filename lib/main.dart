import 'package:flutter/material.dart';
import 'contact_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Developer Card'),
          centerTitle: true,
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 60,
                  child: Icon(Icons.person, size: 70),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Віталій Шалівський',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Flutter Developer',
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 20),
                const Divider(),
                ContactCard(
                  icon: Icons.email,
                  text:  'vitaliy.shalivskyi@example.com',
                ),
                ContactCard(
                  icon: Icons.code,
                  text: 'Flutter / Dart',
                ),
                ContactCard(
                  icon: Icons.location_on,
                  text: 'Україна',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
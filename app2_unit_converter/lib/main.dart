import 'package:flutter/material.dart';
import 'cgpa_tab.dart';
import 'converter_tab.dart';

void main() => runApp(const UtilityApp());

class UtilityApp extends StatelessWidget {
  const UtilityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Unit & CGPA',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Smart Unit & CGPA'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.swap_horiz), text: 'Converter'),
                Tab(icon: Icon(Icons.school), text: 'CGPA'),
              ],
            ),
          ),
          body: const TabBarView(children: [ConverterTab(), CgpaTab()]),
        ),
      ),
    );
  }
}
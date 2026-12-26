import 'package:flutter/material.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatefulWidget {
  const ProfileApp({super.key});

  @override
  State<ProfileApp> createState() => _ProfileAppState();
}

class _ProfileAppState extends State<ProfileApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Digital ID',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, brightness: Brightness.light),
      darkTheme: ThemeData(colorSchemeSeed: Colors.indigo, brightness: Brightness.dark),
      themeMode: _themeMode,
      home: ProfileScreen(
        isDark: _themeMode == ThemeMode.dark,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  const ProfileScreen({super.key, required this.isDark, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Digital ID'),
        actions: [
          const Icon(Icons.light_mode),
          Switch(value: isDark, onChanged: onThemeChanged),
          const Icon(Icons.dark_mode),
          const SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 60,
                  child: Text('WM', style: TextStyle(fontSize: 40)),
                ),
                const SizedBox(height: 16),
                Text(
                  'Wasiu Mubarak Ayomide',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                const Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.badge),
                        title: Text('Matric No.'),
                        subtitle: Text('24/10MSC069'),
                      ),
                      ListTile(
                        leading: Icon(Icons.school),
                        title: Text('Department'),
                        subtitle: Text('Computer Science'),
                      ),
                      ListTile(
                        leading: Icon(Icons.stairs),
                        title: Text('Level'),
                        subtitle: Text('300 Level'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.person),
                    title: Text('About me'),
                    subtitle: Text('THINK BEYOND LIMITS. LEARN WITHOUT BOUNDARIES. BUILD FOR IMPACT'),
                  ),
                ),
                const SizedBox(height: 8),
                const Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.email),
                        title: Text('Email'),
                        subtitle: Text('flutterwasiu@gmail.com'),
                      ),
                      ListTile(
                        leading: Icon(Icons.phone),
                        title: Text('Phone'),
                        subtitle: Text('+234 7032836928'),
                      ),
                      ListTile(
                        leading: Icon(Icons.code),
                        title: Text('GitHub'),
                        subtitle: Text('flutterwasiu-arch'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
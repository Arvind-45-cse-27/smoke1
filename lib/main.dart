import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'stm_status_screen.dart';
import 'lcd_display_screen.dart';
import 'wifi_status_screen.dart';
import 'voltage_screen.dart';
import 'sensor_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const SmokeApp());
}

class SmokeApp extends StatelessWidget {
  const SmokeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smoke App',
      debugShowCheckedModeBanner: false,
      home: const PasswordScreen(),
    );
  }
}

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final TextEditingController _controller = TextEditingController();
  final String _correctPassword = "1234";

  void _checkPassword() {
    if (_controller.text == _correctPassword) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>  HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Incorrect Password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Enter Password", style: TextStyle(fontSize: 24)),
              const SizedBox(height: 20),
              TextField(
                controller: _controller,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _checkPassword,
                child: const Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Map<String, dynamic>> items =  [
    {"title": "sensor(mq)", "image": "assets/sensor.png","screen": SensorScreen()},
    {"title": "wifi(esp8266)", "image": "assets/wifi.png","screen": WiFiStatusScreen()},
    {"title": "arduino", "image": "assets/arduino.png", "screen": STMStatusScreen()},
    {"title": "Lcd(display)", "image": "assets/lcd.png", "screen": LcdDisplayScreen()},
    {"title": "voltage", "image": "assets/voltmeter.png","screen": VoltageScreen()},
    {"title": "about", "image": "assets/info.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE0F7FA), // Soft blue background
      appBar: AppBar(
        title: const Text(
          'SMOKE DETECTION APP',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF333333), // Dark charcoal color
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: items.map((item) {
            return GestureDetector(
              onTap: () {
                if (item['screen'] != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => item['screen']),
                  );
                } else {
                  // No action for empty screens yet
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFFFDE9F0), // Light pink for inside grid
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(item["image"]!, height: 100, width: 100),
                    const SizedBox(height: 10),
                    Text(
                      item["title"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
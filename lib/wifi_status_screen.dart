import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WiFiStatusScreen extends StatefulWidget {
  const WiFiStatusScreen({super.key});

  @override
  State<WiFiStatusScreen> createState() => _WiFiStatusScreenState();
}

class _WiFiStatusScreenState extends State<WiFiStatusScreen> {
  bool isConnected = false;
  String lastChecked = "Not yet checked";

  void checkConnection() {
    setState(() {
      // Simulate checking connection (replace with actual logic later)
      isConnected = !isConnected;
      lastChecked = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F7FA),  // Light Blue same as your STM screen
      appBar: AppBar(
        title: const Text(
          "WiFi Module (ESP8266) Status",
          style: TextStyle(fontWeight: FontWeight.bold,color:Colors.white),
        ),
        backgroundColor: const Color(0xFF333333),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "WiFi Module Status",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Image.asset(
                'assets/wifi_module.png', // <-- You will place new image here
                height: 200,
                width: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              Text(
                isConnected ? "Connected" : "Not Connected",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isConnected ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: checkConnection,
                child: const Text("Check Connection"),
              ),
              const SizedBox(height: 10),
              Text(
                "Last Checked: $lastChecked",
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
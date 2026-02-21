import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class STMStatusScreen extends StatefulWidget {
  const STMStatusScreen({super.key});

  @override
  State<STMStatusScreen> createState() => _STMStatusScreenState();
}

class _STMStatusScreenState extends State<STMStatusScreen> {
  String connectionStatus = "Unknown";
  String lastChecked = "Never";

  void _checkSTMConnection() {
    bool isConnected = true; // This is dummy, later you will connect actual STM logic

    setState(() {
      connectionStatus = isConnected ? "Connected" : "Not Connected";
      lastChecked = DateFormat('yyyy-MM-dd – kk:mm:ss').format(DateTime.now());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("STM STATUS")),
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              const Text(
                "STM STATUS",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Image.asset("assets/stm.png", height: 180),
              const SizedBox(height: 20),
              Text(
                "Status: $connectionStatus",
                style: TextStyle(
                  fontSize: 20,
                  color: connectionStatus == "Connected"
                      ? Colors.green
                      : connectionStatus == "Not Connected"
                      ? Colors.red
                      : Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Last Checked: $lastChecked",
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _checkSTMConnection,
                child: const Text("Check Connection"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
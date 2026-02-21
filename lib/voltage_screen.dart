import 'package:flutter/material.dart';

class VoltageScreen extends StatelessWidget {
  const VoltageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD6EEFF), // same light blue as other pages
      appBar: AppBar(
        backgroundColor: Color(0xFF333333), // dark header
        title: const Text(
          'Voltage Status',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Current Voltage:',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '230 V', // here you will update this value from Firebase later
              style: TextStyle(
                fontSize: 40,
                color: Colors.green, // you can choose any color for voltage value
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
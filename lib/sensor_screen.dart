import 'package:flutter/material.dart';

class SensorScreen extends StatefulWidget {
  const SensorScreen({super.key});

  @override
  State<SensorScreen> createState() => _SensorScreenState();
}

class _SensorScreenState extends State<SensorScreen> {
  // Just for now, let's simulate gas value
  double gasValue = 200; // You can change this for testing

  // This function returns color based on gasValue
  Color getGasValueColor() {
    if (gasValue <= 200) {
      return Colors.green;
    } else if (gasValue <= 400) {
      return Colors.yellow;
    } else if (gasValue <= 600) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD6EEFF), // light blue background same as others
      appBar: AppBar(
        backgroundColor: const Color(0xFF333333), // dark header
        title: const Text(
          'Gas Sensor (MQ)',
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
            Image.asset(
              'assets/gas_sensor.png',  // replace with your new image
              width: 250, // make image big and center aligned
              height: 200,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 30),
            const Text(
              'Gas Volume:',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '${gasValue.toStringAsFixed(2)} ppm',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: getGasValueColor(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';


class LcdGraphScreen extends StatefulWidget {
  const LcdGraphScreen({super.key});

  @override
  State<LcdGraphScreen> createState() => _LcdGraphScreenState();
}

class _LcdGraphScreenState extends State<LcdGraphScreen> {
  String selectedData = 'Power Factor';
  String selectedDuration = 'Seconds';

  final List<String> dataOptions = ['Power Factor', 'Gas Threshold'];
  final List<String> durationOptions = [
    'Seconds',
    'Minutes',
    'Hours',
    'Days',
    'Months',
    'Years'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDE9F0), // light pink background
      appBar: AppBar(
        title: const Text(
          'LCD Graph',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF333333), // dark header
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dropdown for selecting data type
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Select Data: ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: selectedData,
                  items: dataOptions
                      .map((data) =>
                      DropdownMenuItem(value: data, child: Text(data)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedData = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Dropdown for selecting duration
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Select Duration: ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: selectedDuration,
                  items: durationOptions
                      .map((duration) =>
                      DropdownMenuItem(value: duration, child: Text(duration)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedDuration = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Placeholder for the Graph
            const Text(
              'Graph Data',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black),
                ),
                child: const Center(
                  child: Text(
                    'Graph will be displayed here',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
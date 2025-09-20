import 'package:flutter/material.dart';

class FlightsPage extends StatelessWidget {
  const FlightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flights'),
      ),
      body: const Center(
        child: Text(
          'Flights (placeholder)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class TrainsPage extends StatelessWidget {
  const TrainsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trains'),
      ),
      body: const Center(
        child: Text(
          'Trains (placeholder)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

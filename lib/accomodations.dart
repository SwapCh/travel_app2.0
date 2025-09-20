import 'package:flutter/material.dart';

class AccomodationsPage extends StatelessWidget {
  const AccomodationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accomodations'),
      ),
      body: const Center(
        child: Text(
          'Accomodations (placeholder)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

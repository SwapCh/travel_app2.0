// import 'package:flutter/material.dart';
// import 'home.dart';
// import 'iternary_planner.dart';
// import 'location_explorer.dart';
// import 'accomodations.dart';
// import 'flights.dart';
// import 'trains.dart';
// import 'buses.dart';
// import 'chatbot.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Travel App',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.teal,
//       ),
//       home: const HomePage(),
//       routes: {
//         '/iternary_planner': (_) => const IternaryPlannerPage(),
//         '/location_explorer': (_) => const LocationExplorerPage(),
//         '/accomodations': (_) => const AccomodationsPage(),
//         '/flights': (_) => const FlightsPage(),
//         '/trains': (_) => const TrainsPage(),
//         '/buses': (_) => const BusesPage(),
//         '/chatbot': (_) => const ChatbotPage(),
//       },
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'home.dart';
// import 'location_explorer.dart';
// import 'iternary_planner.dart';
// import 'accomodations.dart';
// import 'flights.dart';
// import 'trains.dart';
// import 'buses.dart';
// import 'chatbot.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Travel App',
//       debugShowCheckedModeBanner: false,
//       initialRoute: '/',
//       routes: {
//         '/': (_) => const HomePage(),
//         '/iternary_planner': (_) => const ItenaryPlannerPage(),
//         '/accomodations': (_) => const AccomodationsPage(),
//         '/flights': (_) => const FlightsPage(),
//         '/trains': (_) => const TrainsPage(),
//         '/buses': (_) => const BusesPage(),
//         '/chatbot': (_) => const ChatbotPage(),
//       },

//       /// ✅ Use onGenerateRoute for location_explorer
//       onGenerateRoute: (settings) {
//         if (settings.name == '/location_explorer') {
//           final place = settings.arguments as String;
//           return MaterialPageRoute(
//             builder: (_) => LocationExplorer(place: place),
//           );
//         }
//         return null;
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'home.dart';
import 'iternary_planner.dart';
import 'location_explorer.dart';
import 'accomodations.dart';
import 'flights.dart';
import 'trains.dart';
import 'buses.dart';
import 'chatbot.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const HomePage(),
      routes: {
        '/iternary_planner': (_) => const IternaryPlannerPage(),
        '/location_explorer': (_) => const LocationExplorerPage(),
        '/accomodations': (_) => const AccomodationsPage(),
        '/flights': (_) => const FlightsPage(),
        '/trains': (_) => const TrainsPage(),
        '/buses': (_) => const BusesPage(),
        '/chatbot': (_) => const ChatbotPage(),
      },
    );
  }
}

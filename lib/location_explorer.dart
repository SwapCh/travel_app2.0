// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class LocationExplorerPage extends StatefulWidget {
//   final String? place;
  
//   const LocationExplorerPage({super.key, this.place});

//   @override
//   State<LocationExplorerPage> createState() => _LocationExplorerPageState();
// }

// class _LocationExplorerPageState extends State<LocationExplorerPage> {
//   List<String> _images = [];
//   List<Map<String, String>> _touristPlaces = [];
//   List<Map<String, dynamic>> _weather = [];
//   bool _loading = true;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     if (widget.place != null) {
//       _loadData();
//     } else {
//       setState(() => _loading = false);
//     }
//   }

//   Future<void> _loadData() async {
//     try {
//       await Future.wait([
//         _fetchTouristPlaces(),
//         _fetchWeather(),
//       ]);
//       setState(() => _loading = false);
//     } catch (e) {
//       setState(() {
//         _error = 'Failed to load data: $e';
//         _loading = false;
//       });
//     }
//   }

//   Future<void> _fetchTouristPlaces() async {
//     // Using dummy data for now - in a real app, you'd fetch from an API
//     setState(() {
//       _touristPlaces = [
//         {"name": "Historic Fort", "info": "A beautiful historic landmark with rich cultural heritage."},
//         {"name": "Local Museum", "info": "Explore the local history and cultural exhibits."},
//         {"name": "Central Market", "info": "Experience local shopping and traditional crafts."},
//         {"name": "City Park", "info": "A peaceful green space perfect for relaxation."},
//         {"name": "Art Gallery", "info": "Contemporary and traditional art exhibitions."},
//       ];
//     });
//   }

//   Future<void> _fetchWeather() async {
//     try {
//       // Using Open-Meteo API (free, no key required) with Delhi coordinates as example
//       final url = "https://api.open-meteo.com/v1/forecast?latitude=28.6&longitude=77.2&daily=temperature_2m_max,temperature_2m_min&forecast_days=3";
//       final res = await http.get(Uri.parse(url));
      
//       if (res.statusCode == 200) {
//         final data = jsonDecode(res.body);
//         setState(() {
//           _weather = List.generate(3, (i) {
//             return {
//               "day": ["Yesterday", "Today", "Tomorrow"][i],
//               "min": data["daily"]["temperature_2m_min"][i].toString(),
//               "max": data["daily"]["temperature_2m_max"][i].toString(),
//             };
//           });
//         });
//       } else {
//         throw Exception('Weather API request failed');
//       }
//     } catch (e) {
//       // Fallback to dummy weather data
//       setState(() {
//         _weather = [
//           {"day": "Today", "min": "22", "max": "28"},
//           {"day": "Tomorrow", "min": "20", "max": "26"},
//           {"day": "Day After", "min": "18", "max": "24"},
//         ];
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.place ?? 'Location Explorer'),
//         backgroundColor: Colors.blue.shade600,
//         foregroundColor: Colors.white,
//       ),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildBody() {
//     if (widget.place == null) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.location_on, size: 64, color: Colors.grey),
//             SizedBox(height: 16),
//             Text(
//               'Select a location to explore',
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//           ],
//         ),
//       );
//     }

//     if (_loading) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(),
//             SizedBox(height: 16),
//             Text('Loading location data...'),
//           ],
//         ),
//       );
//     }

//     if (_error != null) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error, size: 64, color: Colors.red),
//             const SizedBox(height: 16),
//             Text(
//               _error!,
//               style: const TextStyle(fontSize: 16, color: Colors.red),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   _loading = true;
//                   _error = null;
//                 });
//                 _loadData();
//               },
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       );
//     }

//     return ListView(
//       padding: const EdgeInsets.all(16),
//       children: [
//         _buildHeader(),
//         const SizedBox(height: 20),
//         _buildTouristPlaces(),
//         const SizedBox(height: 20),
//         _buildWeather(),
//       ],
//     );
//   }

//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.blue.shade400, Colors.blue.shade600],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Welcome to ${widget.place}',
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'Discover amazing places and experiences',
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.white70,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTouristPlaces() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Popular Places',
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
//         SizedBox(
//           height: 180,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: _touristPlaces.length,
//             itemBuilder: (context, index) {
//               final place = _touristPlaces[index];
//               return GestureDetector(
//                 onTap: () {
//                   _showPlaceDetails(place);
//                 },
//                 child: Container(
//                   width: 200,
//                   margin: const EdgeInsets.only(right: 12),
//                   child: Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           height: 100,
//                           decoration: BoxDecoration(
//                             color: Colors.blue.shade100,
//                             borderRadius: const BorderRadius.vertical(
//                               top: Radius.circular(12),
//                             ),
//                           ),
//                           child: const Center(
//                             child: Icon(
//                               Icons.place,
//                               size: 40,
//                               color: Colors.blue,
//                             ),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 place['name']!,
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 14,
//                                 ),
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 place['info']!,
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.grey.shade600,
//                                 ),
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildWeather() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Weather Forecast',
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
//         Card(
//           elevation: 2,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Column(
//             children: _weather.map((w) {
//               return ListTile(
//                 leading: const Icon(Icons.wb_sunny, color: Colors.orange),
//                 title: Text(w['day']!),
//                 subtitle: Text('Min: ${w['min']}°C  |  Max: ${w['max']}°C'),
//                 trailing: const Icon(Icons.thermostat),
//               );
//             }).toList(),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showPlaceDetails(Map<String, String> place) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(place['name']!),
//         content: Text(place['info']!),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: const Text('Close'),
//           ),
//         ],
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';

class LocationExplorerPage extends StatelessWidget {
  const LocationExplorerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // For now this page is deliberately minimal / empty per your request.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Location Explorer'),
      ),
      body: const Center(
        child: Text(
          'Location Explorer (empty placeholder)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

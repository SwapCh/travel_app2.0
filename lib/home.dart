// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;

// // /// Replace this with your Unsplash API Key if you want to.
// // const String unsplashApiKey = "JWw2z4Mfk07EOFK35aBPg0m8BWY3QgAVknYC6xq0qrg";

// // class HomePage extends StatefulWidget {
// //   const HomePage({super.key});

// //   @override
// //   State<HomePage> createState() => _HomePageState();
// // }

// // class _HomePageState extends State<HomePage> {
// //   final List<String> _queries = const [
// //     'jaipur',
// //     'agra',
// //     'goa',
// //     'kerala',
// //     'ladakh',
// //     'varanasi'
// //   ];

// //   List<String> _imageUrls = <String>[];
// //   bool _isLoading = true;
// //   bool _hasError = false;

// //   final PageController _pageController = PageController();
// //   int _currentPage = 0;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _fetchImages();
// //   }

// //   @override
// //   void dispose() {
// //     _pageController.dispose();
// //     super.dispose();
// //   }

// //   Future<void> _fetchImages() async {
// //     try {
// //       final List<String> urls = <String>[];
// //       for (final query in _queries) {
// //         final uri = Uri.parse(
// //             'https://api.unsplash.com/search/photos?query=$query&client_id=$unsplashApiKey&per_page=1');
// //         final response = await http.get(uri);
// //         if (response.statusCode == 200) {
// //           final Map<String, dynamic> data = json.decode(response.body);
// //           if (data['results'] != null && data['results'].isNotEmpty) {
// //             final String? url = data['results'][0]['urls']?['regular'] as String?;
// //             if (url != null) {
// //               urls.add(url);
// //             }
// //           }
// //         }
// //       }

// //       if (mounted) {
// //         setState(() {
// //           _imageUrls = urls;
// //           _isLoading = false;
// //           _hasError = urls.isEmpty;
// //         });
// //       }
// //     } catch (e) {
// //       if (mounted) {
// //         setState(() {
// //           _isLoading = false;
// //           _hasError = true;
// //         });
// //       }
// //     }
// //   }

// //   void _navigateTo(String route) {
// //     Navigator.of(context).pushNamed(route);
// //   }

// //   Widget _buildFeatureIcon({
// //     required IconData icon,
// //     required String label,
// //     required String route,
// //   }) {
// //     return GestureDetector(
// //       onTap: () => _navigateTo(route),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: <Widget>[
// //           Container(
// //             decoration: BoxDecoration(
// //               color: Colors.white,
// //               borderRadius: BorderRadius.circular(14),
// //               boxShadow: const <BoxShadow>[
// //                 BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
// //               ],
// //             ),
// //             padding: const EdgeInsets.all(12),
// //             child: CircleAvatar(
// //               radius: 24,
// //               backgroundColor: Colors.teal.shade50,
// //               child: Icon(icon, size: 26, color: Colors.teal.shade700),
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           Text(
// //             label,
// //             textAlign: TextAlign.center,
// //             style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () => _navigateTo('/chatbot'),
// //         backgroundColor: Colors.teal,
// //         child: const Icon(Icons.chat),
// //       ),
// //       body: SafeArea(
// //         child: SingleChildScrollView(
// //           child: Column(
// //             children: <Widget>[
// //               // --- Carousel (PageView) with search overlay ---
// //               Stack(
// //                 alignment: Alignment.center,
// //                 children: <Widget>[
// //                   SizedBox(
// //                     height: 320,
// //                     child: _isLoading
// //                         ? const Center(child: CircularProgressIndicator())
// //                         : (_hasError
// //                             ? Container(
// //                                 color: Colors.grey.shade200,
// //                                 child: const Center(
// //                                   child: Text('Failed to load images'),
// //                                 ),
// //                               )
// //                             : PageView.builder(
// //                                 controller: _pageController,
// //                                 itemCount: _imageUrls.length,
// //                                 onPageChanged: (index) {
// //                                   setState(() {
// //                                     _currentPage = index;
// //                                   });
// //                                 },
// //                                 itemBuilder: (context, index) {
// //                                   return ClipRRect(
// //                                     borderRadius: BorderRadius.zero,
// //                                     child: Image.network(
// //                                       _imageUrls[index],
// //                                       width: double.infinity,
// //                                       height: 320,
// //                                       fit: BoxFit.cover,
// //                                       loadingBuilder: (context, child, progress) {
// //                                         if (progress == null) return child;
// //                                         return const Center(
// //                                             child: CircularProgressIndicator());
// //                                       },
// //                                       errorBuilder: (context, error, stackTrace) {
// //                                         return Container(
// //                                           color: Colors.grey.shade300,
// //                                           child: const Center(
// //                                               child: Icon(Icons.broken_image)),
// //                                         );
// //                                       },
// //                                     ),
// //                                   );
// //                                 },
// //                               )),
// //                   ),

// //                   // Page indicator dots
// //                   Positioned(
// //                     bottom: 16,
// //                     child: Row(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: List.generate(_imageUrls.length, (index) {
// //                         return Container(
// //                           margin: const EdgeInsets.symmetric(horizontal: 4),
// //                           width: _currentPage == index ? 12 : 8,
// //                           height: _currentPage == index ? 12 : 8,
// //                           decoration: BoxDecoration(
// //                             shape: BoxShape.circle,
// //                             color: _currentPage == index
// //                                 ? Colors.white
// //                                 : Colors.white54,
// //                           ),
// //                         );
// //                       }),
// //                     ),
// //                   ),

// //                   // Search bar overlay
// //                   Positioned(
// //                     top: 20,
// //                     left: 16,
// //                     right: 16,
// //                     child: GestureDetector(
// //                       onTap: () => _navigateTo('/location_explorer'),
// //                       child: Container(
// //                         height: 54,
// //                         padding: const EdgeInsets.symmetric(horizontal: 16),
// //                         decoration: BoxDecoration(
// //                           color: Colors.white,
// //                           borderRadius: BorderRadius.circular(28),
// //                           boxShadow: const <BoxShadow>[
// //                             BoxShadow(color: Colors.black12, blurRadius: 8),
// //                           ],
// //                         ),
// //                         child: Row(
// //                           children: const <Widget>[
// //                             Icon(Icons.search, color: Colors.grey),
// //                             SizedBox(width: 12),
// //                             Expanded(
// //                               child: Text(
// //                                 'Search destinations...',
// //                                 style: TextStyle(color: Colors.grey, fontSize: 16),
// //                               ),
// //                             ),
// //                             Icon(Icons.mic, color: Colors.grey),
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(height: 20),

// //               // --- Six icons in grid ---
// //               Padding(
// //                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //                 child: GridView.count(
// //                   crossAxisCount: 3,
// //                   crossAxisSpacing: 12,
// //                   mainAxisSpacing: 12,
// //                   childAspectRatio: 0.9,
// //                   shrinkWrap: true,
// //                   physics: const NeverScrollableScrollPhysics(),
// //                   children: <Widget>[
// //                     _buildFeatureIcon(
// //                         icon: Icons.event,
// //                         label: 'Itenary Planner',
// //                         route: '/iternary_planner'),
// //                     _buildFeatureIcon(
// //                         icon: Icons.explore,
// //                         label: 'Location Explorer',
// //                         route: '/location_explorer'),
// //                     _buildFeatureIcon(
// //                         icon: Icons.hotel,
// //                         label: 'Accomodations',
// //                         route: '/accomodations'),
// //                     _buildFeatureIcon(
// //                         icon: Icons.flight, label: 'Flights', route: '/flights'),
// //                     _buildFeatureIcon(
// //                         icon: Icons.train, label: 'Trains', route: '/trains'),
// //                     _buildFeatureIcon(
// //                         icon: Icons.directions_bus, label: 'Buses', route: '/buses'),
// //                   ],
// //                 ),
// //               ),

// //               const SizedBox(height: 30),

// //               // --- Example CTA section ---
// //               Padding(
// //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// //                 child: Container(
// //                   width: double.infinity,
// //                   padding: const EdgeInsets.all(18),
// //                   decoration: BoxDecoration(
// //                     color: Colors.white,
// //                     borderRadius: BorderRadius.circular(12),
// //                     boxShadow: const <BoxShadow>[
// //                       BoxShadow(color: Colors.black12, blurRadius: 8),
// //                     ],
// //                   ),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: const <Widget>[
// //                       Text(
// //                         'Get special offers, and more!',
// //                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                       ),
// //                       SizedBox(height: 8),
// //                       Text(
// //                         'Subscribe to our newsletter for travel deals and curated trips.',
// //                         style: TextStyle(fontSize: 14),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 60),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }



// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:carousel_slider/carousel_slider.dart';

// /// Replace this with your Unsplash API Key if you want to.
// const String unsplashApiKey = "JWw2z4Mfk07EOFK35aBPg0m8BWY3QgAVknYC6xq0qrg";

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final List<String> _queries = const [
//     'jaipur',
//     'agra',
//     'goa',
//     'kerala',
//     'ladakh',
//     'varanasi'
//   ];

//   List<String> _imageUrls = <String>[];
//   bool _isLoading = true;
//   bool _hasError = false;

//   @override
//   void initState() {
//     super.initState();
//     _fetchImages();
//   }

//   Future<void> _fetchImages() async {
//     try {
//       final List<String> urls = <String>[];
//       for (final query in _queries) {
//         final uri = Uri.parse(
//             'https://api.unsplash.com/search/photos?query=$query&client_id=$unsplashApiKey&per_page=1');
//         final response = await http.get(uri);
//         if (response.statusCode == 200) {
//           final Map<String, dynamic> data = json.decode(response.body);
//           if (data['results'] != null && data['results'].isNotEmpty) {
//             final String? url = data['results'][0]['urls']?['regular'] as String?;
//             if (url != null) {
//               urls.add(url);
//             }
//           }
//         }
//       }

//       if (mounted) {
//         setState(() {
//           _imageUrls = urls;
//           _isLoading = false;
//           _hasError = urls.isEmpty;
//         });
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//           _hasError = true;
//         });
//       }
//     }
//   }

//   void _navigateTo(String route) {
//     Navigator.of(context).pushNamed(route);
//   }

//   Widget _buildFeatureIcon({
//     required IconData icon,
//     required String label,
//     required String route,
//   }) {
//     return GestureDetector(
//       onTap: () => _navigateTo(route),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: <Widget>[
//           Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(14),
//               boxShadow: const <BoxShadow>[
//                 BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
//               ],
//             ),
//             padding: const EdgeInsets.all(12),
//             child: CircleAvatar(
//               radius: 24,
//               backgroundColor: Colors.teal.shade50,
//               child: Icon(icon, size: 26, color: Colors.teal.shade700),
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             label,
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // fixed chatbot button at bottom-right
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _navigateTo('/chatbot'),
//         backgroundColor: Colors.teal,
//         child: const Icon(Icons.chat),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: <Widget>[
//               // --- Carousel with search overlay ---
//               Stack(
//                 alignment: Alignment.center,
//                 children: <Widget>[
//                   // Carousel or placeholder
//                   SizedBox(
//                     height: 320,
//                     child: _isLoading
//                         ? const Center(child: CircularProgressIndicator())
//                         : (_hasError
//                             ? Container(
//                                 color: Colors.grey.shade200,
//                                 child: const Center(
//                                   child: Text('Failed to load images'),
//                                 ),
//                               )
//                             : CarouselSlider(
//                                 options: CarouselOptions(
//                                   height: 320,
//                                   viewportFraction: 1.0,
//                                   autoPlay: true,
//                                 ),
//                                 items: _imageUrls.map((String url) {
//                                   return Builder(
//                                     builder: (BuildContext context) {
//                                       return ClipRRect(
//                                         borderRadius: BorderRadius.zero,
//                                         child: Image.network(
//                                           url,
//                                           width: double.infinity,
//                                           height: 320,
//                                           fit: BoxFit.cover,
//                                           loadingBuilder:
//                                               (context, child, loadingProgress) {
//                                             if (loadingProgress == null) {
//                                               return child;
//                                             }
//                                             return const Center(
//                                               child: CircularProgressIndicator(),
//                                             );
//                                           },
//                                           errorBuilder: (context, error, stackTrace) {
//                                             return Container(
//                                               color: Colors.grey.shade300,
//                                               child: const Center(
//                                                   child: Icon(Icons.broken_image)),
//                                             );
//                                           },
//                                         ),
//                                       );
//                                     },
//                                   );
//                                 }).toList(),
//                               )),
//                   ),

//                   // Search bar overlay
//                   Positioned(
//                     top: 20,
//                     left: 16,
//                     right: 16,
//                     child: GestureDetector(
//                       onTap: () => _navigateTo('/location_explorer'),
//                       child: Container(
//                         height: 54,
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(28),
//                           boxShadow: const <BoxShadow>[
//                             BoxShadow(color: Colors.black12, blurRadius: 8),
//                           ],
//                         ),
//                         child: Row(
//                           children: const <Widget>[
//                             Icon(Icons.search, color: Colors.grey),
//                             SizedBox(width: 12),
//                             Expanded(
//                               child: Text(
//                                 'Search destinations...',
//                                 style: TextStyle(color: Colors.grey, fontSize: 16),
//                               ),
//                             ),
//                             Icon(Icons.mic, color: Colors.grey),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               // --- Six icons: 3 x 2 grid ---
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 child: GridView.count(
//                   crossAxisCount: 3,
//                   crossAxisSpacing: 12,
//                   mainAxisSpacing: 12,
//                   childAspectRatio: 0.9,
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   children: <Widget>[
//                     _buildFeatureIcon(
//                         icon: Icons.event,
//                         label: 'Itenary Planner',
//                         route: '/iternary_planner'),
//                     _buildFeatureIcon(
//                         icon: Icons.explore,
//                         label: 'Location Explorer',
//                         route: '/location_explorer'),
//                     _buildFeatureIcon(
//                         icon: Icons.hotel, label: 'Accomodations', route: '/accomodations'),
//                     _buildFeatureIcon(
//                         icon: Icons.flight, label: 'Flights', route: '/flights'),
//                     _buildFeatureIcon(
//                         icon: Icons.train, label: 'Trains', route: '/trains'),
//                     _buildFeatureIcon(
//                         icon: Icons.directions_bus, label: 'Buses', route: '/buses'),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 30),

//               // Optional: a CTA section similar to image
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(18),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: const <BoxShadow>[
//                       BoxShadow(color: Colors.black12, blurRadius: 8),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: const <Widget>[
//                       Text(
//                         'Get special offers, and more!',
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                       SizedBox(height: 8),
//                       Text(
//                         'Subscribe to our newsletter for travel deals and curated trips.',
//                         style: TextStyle(fontSize: 14),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 60),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:carousel_slider/carousel_slider.dart';

/// Replace this with your Unsplash API Key if you want to.
const String unsplashApiKey = "JWw2z4Mfk07EOFK35aBPg0m8BWY3QgAVknYC6xq0qrg";

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _queries = const [
    'jaipur',
    'agra',
    'goa',
    'kerala',
    'ladakh',
    'varanasi'
  ];

  List<String> _imageUrls = <String>[];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _fetchImages();
  }

  Future<void> _fetchImages() async {
    try {
      final List<String> urls = <String>[];
      for (final query in _queries) {
        final uri = Uri.parse(
            'https://api.unsplash.com/search/photos?query=$query&client_id=$unsplashApiKey&per_page=1');
        final response = await http.get(uri);
        if (response.statusCode == 200) {
          final Map<String, dynamic> data = json.decode(response.body);
          if (data['results'] != null && data['results'].isNotEmpty) {
            final String? url =
                data['results'][0]['urls']?['regular'] as String?;
            if (url != null) {
              urls.add(url);
            }
          }
        }
      }

      if (mounted) {
        setState(() {
          _imageUrls = urls;
          _isLoading = false;
          _hasError = urls.isEmpty;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _hasError = true;
        });
      }
    }
  }

  void _navigateTo(String route) {
    Navigator.of(context).pushNamed(route);
  }

  Widget _buildFeatureIcon({
    required IconData icon,
    required String label,
    required String route,
  }) {
    return GestureDetector(
      onTap: () => _navigateTo(route),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const <BoxShadow>[
                BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: CircleAvatar(
              radius: 24,
              backgroundColor: Colors.teal.shade50,
              child: Icon(icon, size: 26, color: Colors.teal.shade700),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateTo('/chatbot'),
        backgroundColor: Colors.teal,
        child: const Icon(Icons.chat),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              // --- Carousel with search overlay ---
              Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  // Carousel or placeholder
                  SizedBox(
                    height: 320,
                    child: _isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : (_hasError
                            ? Container(
                                color: Colors.grey.shade200,
                                child: const Center(
                                  child: Text('Failed to load images'),
                                ),
                              )
                            : CarouselSlider(
                                options: CarouselOptions(
                                  height: 320,
                                  viewportFraction: 1.0,
                                  autoPlay: true,
                                ),
                                items: _imageUrls.map((String url) {
                                  return Builder(
                                    builder: (BuildContext context) {
                                      return ClipRRect(
                                        borderRadius: BorderRadius.zero,
                                        child: Image.network(
                                          url,
                                          width: double.infinity,
                                          height: 320,
                                          fit: BoxFit.cover,
                                          loadingBuilder:
                                              (context, child, loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child;
                                            }
                                            return const Center(
                                              child: CircularProgressIndicator(),
                                            );
                                          },
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              color: Colors.grey.shade300,
                                              child: const Center(
                                                  child: Icon(Icons.broken_image)),
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  );
                                }).toList(),
                              ))),
                  // Search bar overlay
                  Positioned(
                    top: 20,
                    left: 16,
                    right: 16,
                    child: GestureDetector(
                      onTap: () => _navigateTo('/location_explorer'),
                      child: Container(
                        height: 54,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: const <BoxShadow>[
                            BoxShadow(color: Colors.black12, blurRadius: 8),
                          ],
                        ),
                        child: Row(
                          children: const <Widget>[
                            Icon(Icons.search, color: Colors.grey),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Search destinations...',
                                style: TextStyle(color: Colors.grey, fontSize: 16),
                              ),
                            ),
                            Icon(Icons.mic, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // --- Six icons in grid ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: GridView.count(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.9,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: <Widget>[
                    _buildFeatureIcon(
                        icon: Icons.event,
                        label: 'Itenary Planner',
                        route: '/iternary_planner'),
                    _buildFeatureIcon(
                        icon: Icons.explore,
                        label: 'Location Explorer',
                        route: '/location_explorer'),
                    _buildFeatureIcon(
                        icon: Icons.hotel, label: 'Accomodations', route: '/accomodations'),
                    _buildFeatureIcon(
                        icon: Icons.flight, label: 'Flights', route: '/flights'),
                    _buildFeatureIcon(
                        icon: Icons.train, label: 'Trains', route: '/trains'),
                    _buildFeatureIcon(
                        icon: Icons.directions_bus, label: 'Buses', route: '/buses'),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // --- CTA section ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(color: Colors.black12, blurRadius: 8),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const <Widget>[
                      Text(
                        'Get special offers, and more!',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Subscribe to our newsletter for travel deals and curated trips.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}

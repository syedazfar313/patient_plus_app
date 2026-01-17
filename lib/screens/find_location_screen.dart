import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/bottom_nav_bar.dart';
//import 'home_screen.dart';
import 'chat_screen.dart';
import 'health_monitor_screen.dart';
import 'add_appointment_screen.dart';
import 'records_screen.dart';

class FindLocationScreen extends StatefulWidget {
  const FindLocationScreen({Key? key}) : super(key: key);

  @override
  State<FindLocationScreen> createState() => _FindLocationScreenState();
}

class _FindLocationScreenState extends State<FindLocationScreen> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _locations = [
    {
      'name': 'City General Hospital',
      'address': '123 Main Street, Downtown',
      'distance': '2.5 km',
      'type': 'Hospital',
      'rating': 4.5,
      'available': true,
      'phone': '+92-123-4567890',
    },
    {
      'name': 'Medicare Clinic',
      'address': '456 Park Avenue',
      'distance': '3.8 km',
      'type': 'Clinic',
      'rating': 4.2,
      'available': true,
      'phone': '+92-123-4567891',
    },
    {
      'name': 'Emergency Care Center',
      'address': '789 Hospital Road',
      'distance': '1.2 km',
      'type': 'Emergency',
      'rating': 4.8,
      'available': true,
      'phone': '+92-123-4567892',
    },
    {
      'name': 'Family Health Clinic',
      'address': '321 Health Street',
      'distance': '4.5 km',
      'type': 'Clinic',
      'rating': 4.0,
      'available': false,
      'phone': '+92-123-4567893',
    },
    {
      'name': 'Metro Medical Center',
      'address': '654 Central Avenue',
      'distance': '5.2 km',
      'type': 'Hospital',
      'rating': 4.6,
      'available': true,
      'phone': '+92-123-4567894',
    },
  ];

  void _onNavItemTapped(int index) {
    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });

    Widget screen;
    switch (index) {
      case 0:
        Navigator.pop(context);
        return;
      case 1:
        screen = const ChatScreen();
        break;
      case 2:
        screen = const HealthMonitorScreen();
        break;
      case 3:
        screen = const AddAppointmentScreen();
        break;
      case 4:
        screen = const RecordsScreen();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.white,
                        size: 26,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Find Location',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              // Content
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: AppColors.lightGray,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Search Bar
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: TextField(
                          onChanged: (value) {
                            setState(() {
                            });
                          },
                          decoration: const InputDecoration(
                            hintText: 'Search hospitals or clinics...',
                            border: InputBorder.none,
                            icon: Icon(Icons.search, color: AppColors.darkBlue),
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Locations List
                      Expanded(
                        child: ListView.builder(
                          itemCount: _locations.length,
                          itemBuilder: (context, index) {
                            final location = _locations[index];
                            return _buildLocationCard(location);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavItemTapped,
      ),
    );
  }

  Widget _buildLocationCard(Map<String, dynamic> location) {
    Color typeColor = location['type'] == 'Hospital'
        ? AppColors.darkBlue
        : location['type'] == 'Emergency'
            ? AppColors.buttonRed
            : Colors.green;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              // Type Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  location['type'],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: typeColor,
                  ),
                ),
              ),
              const Spacer(),
              // Distance
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16, color: AppColors.buttonRed),
                  const SizedBox(width: 5),
                  Text(
                    location['distance'],
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkBlue,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Name
          Text(
            location['name'],
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          // Address
          Row(
            children: [
              const Icon(Icons.place, size: 16, color: Colors.grey),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  location['address'],
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Rating & Phone
          Row(
            children: [
              // Rating
              Row(
                children: [
                  const Icon(Icons.star, size: 16, color: Colors.amber),
                  const SizedBox(width: 5),
                  Text(
                    location['rating'].toString(),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              // Availability
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: location['available']
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  location['available'] ? 'Open' : 'Closed',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: location['available'] ? Colors.green : Colors.red,
                  ),
                ),
              ),
              const Spacer(),
              // Call Button
              IconButton(
                icon: const Icon(Icons.phone, color: AppColors.darkBlue),
                onPressed: () {
                  // Call functionality
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Calling ${location['phone']}'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
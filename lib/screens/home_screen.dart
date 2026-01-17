import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/menu_card.dart';
import '../widgets/bottom_nav_bar.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';
import 'health_monitor_screen.dart';
import 'add_appointment_screen.dart';
import 'records_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  void _onNavItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    Widget screen;
    switch (index) {
      case 0:
        return; // Already on home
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.menu,
                        color: AppColors.white,
                        size: 28,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      },
                    ),
                    const Text(
                      'Home',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance the layout
                  ],
                ),
              ),
              // Menu Cards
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
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        MenuCard(
                          icon: Icons.location_on,
                          title: 'Find a location',
                          onTap: () {},
                        ),
                        MenuCard(
                          icon: Icons.medical_services_outlined,
                          title: 'Choose a doctor',
                          onTap: () {},
                        ),
                        MenuCard(
                          icon: Icons.add_circle_outline,
                          title: 'Make an appointment',
                          onTap: () {},
                        ),
                        MenuCard(
                          icon: Icons.calendar_today,
                          title: 'ER waiting period',
                          onTap: () {},
                        ),
                        MenuCard(
                          icon: Icons.local_hospital,
                          title: 'Find an urgent care location',
                          backgroundColor: AppColors.buttonRed,
                          onTap: () {},
                        ),
                      ],
                    ),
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
}
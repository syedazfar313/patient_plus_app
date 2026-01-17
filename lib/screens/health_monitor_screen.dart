import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'chat_screen.dart';
import 'add_appointment_screen.dart';
import 'records_screen.dart';

class HealthMonitorScreen extends StatefulWidget {
  const HealthMonitorScreen({Key? key}) : super(key: key);

  @override
  State<HealthMonitorScreen> createState() => _HealthMonitorScreenState();
}

class _HealthMonitorScreenState extends State<HealthMonitorScreen> {
  int _currentIndex = 2;

  void _onNavItemTapped(int index) {
    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });

    Widget screen;
    switch (index) {
      case 0:
        screen = const HomeScreen();
        break;
      case 1:
        screen = const ChatScreen();
        break;
      case 2:
        return; // Already on this screen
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
                      onPressed: () {},
                    ),
                    const Text(
                      'Health Monitor',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 48),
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
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Health Vitals',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Heart Rate Card
                        _buildVitalCard(
                          icon: Icons.favorite,
                          title: 'Heart Rate',
                          value: '72',
                          unit: 'bpm',
                          status: 'Normal',
                          statusColor: Colors.green,
                          iconColor: AppColors.buttonRed,
                        ),
                        const SizedBox(height: 15),
                        // Blood Pressure Card
                        _buildVitalCard(
                          icon: Icons.bloodtype,
                          title: 'Blood Pressure',
                          value: '120/80',
                          unit: 'mmHg',
                          status: 'Normal',
                          statusColor: Colors.green,
                          iconColor: AppColors.darkBlue,
                        ),
                        const SizedBox(height: 15),
                        // Temperature Card
                        _buildVitalCard(
                          icon: Icons.thermostat,
                          title: 'Body Temperature',
                          value: '98.6',
                          unit: '°F',
                          status: 'Normal',
                          statusColor: Colors.green,
                          iconColor: Colors.orange,
                        ),
                        const SizedBox(height: 15),
                        // Oxygen Level Card
                        _buildVitalCard(
                          icon: Icons.air,
                          title: 'Oxygen Level',
                          value: '98',
                          unit: '%',
                          status: 'Normal',
                          statusColor: Colors.green,
                          iconColor: Colors.blue,
                        ),
                        const SizedBox(height: 15),
                        // Weight Card
                        _buildVitalCard(
                          icon: Icons.monitor_weight,
                          title: 'Weight',
                          value: '70',
                          unit: 'kg',
                          status: 'Healthy',
                          statusColor: Colors.green,
                          iconColor: Colors.purple,
                        ),
                        const SizedBox(height: 25),
                        // Last Updated
                        Center(
                          child: Text(
                            'Last updated: Today, 10:30 AM',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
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

  Widget _buildVitalCard({
    required IconData icon,
    required String title,
    required String value,
    required String unit,
    required String status,
    required Color statusColor,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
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
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 30,
            ),
          ),
          const SizedBox(width: 15),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBlue,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      unit,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
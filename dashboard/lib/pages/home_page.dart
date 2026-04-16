import 'package:flutter/material.dart';
import '../widgets/header_section.dart';
import '../widgets/weather_card.dart';
import '../widgets/device_card.dart';
import '../widgets/bottom_nav.dart';
import 'device_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> devices = [
    {
      'title': 'Living Room Light',
      'icon': Icons.lightbulb_outline,
      'isOn': true,
    },
    {'title': 'Bedroom AC', 'icon': Icons.ac_unit, 'isOn': false},
    {'title': 'Home Wi-Fi', 'icon': Icons.wifi, 'isOn': true},
    {'title': 'Smart Fridge', 'icon': Icons.kitchen, 'isOn': false},
  ];

  @override
  Widget build(BuildContext context) {
    final runningCount = devices
        .where((device) => device['isOn'] == true)
        .length;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderSection(),

              const SizedBox(height: 24),

              const WeatherCard(),

              const SizedBox(height: 28),

              const Text(
                'Smart Devices',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              Center(
                child: Text(
                  '$runningCount devices are running!',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: GridView.builder(
                  itemCount: devices.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, index) {
                    final device = devices[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DeviceDetailPage(
                              title: device['title'],
                              icon: device['icon'],
                            ),
                          ),
                        );
                      },
                      child: DeviceCard(
                        title: device['title'],
                        icon: device['icon'],
                        initialState: device['isOn'],
                        onChanged: (value) {
                          setState(() {
                            devices[index]['isOn'] = value;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(
        selectedIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

class DeviceDetailPage extends StatefulWidget {
  final String title;
  final IconData icon;

  const DeviceDetailPage({super.key, required this.title, required this.icon});

  @override
  State<DeviceDetailPage> createState() => _DeviceDetailPageState();
}

class _DeviceDetailPageState extends State<DeviceDetailPage> {
  double power = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 24),

              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(widget.icon, size: 64, color: Colors.blue),
              ),

              const SizedBox(height: 24),

              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              Text(
                'Power: ${power.round()}%',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),

              Slider(
                value: power,
                min: 0,
                max: 100,
                divisions: 100,
                label: '${power.round()}%',
                onChanged: (value) {
                  setState(() {
                    power = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

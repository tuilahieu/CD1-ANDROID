import 'package:flutter/material.dart';

class DeviceCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final bool initialState;
  final Function(bool) onChanged;

  const DeviceCard({
    super.key,
    required this.title,
    required this.icon,
    required this.initialState,
    required this.onChanged,
  });

  @override
  State<DeviceCard> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard> {
  late bool isOn;

  @override
  void initState() {
    super.initState();
    isOn = widget.initialState;
  }

  @override
  void didUpdateWidget(covariant DeviceCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialState != widget.initialState) {
      isOn = widget.initialState;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isOn ? const Color(0xFFEAF4FF) : const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(widget.icon, size: 50, color: isOn ? Colors.blue : Colors.grey),

          Text(
            widget.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isOn ? Colors.blue.shade900 : Colors.black87,
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isOn ? 'ON' : 'OFF',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isOn ? Colors.blue : Colors.grey,
                ),
              ),
              Switch(
                value: isOn,
                activeColor: Colors.blue,
                onChanged: (value) {
                  setState(() {
                    isOn = value;
                  });

                  widget.onChanged(value);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

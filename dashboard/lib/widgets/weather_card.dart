import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherCard extends StatefulWidget {
  const WeatherCard({super.key});

  @override
  State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
  String city = 'Hanoi';
  String temperature = '--';
  String humidity = '--';
  String weather = 'Loading...';
  IconData weatherIcon = Icons.cloud;

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  Future<void> fetchWeather() async {
    const url =
        'https://api.open-meteo.com/v1/forecast?latitude=21.0285&longitude=105.8542&current=temperature_2m,relative_humidity_2m,weather_code';

    try {
      final response = await http.get(Uri.parse(url));
      final data = jsonDecode(response.body);

      final current = data['current'];

      final temp = current['temperature_2m'];
      final hum = current['relative_humidity_2m'];
      final code = current['weather_code'];

      String condition;
      IconData icon;

      if (code == 0) {
        condition = 'Clear';
        icon = Icons.wb_sunny;
      } else if (code >= 1 && code <= 3) {
        condition = 'Cloudy';
        icon = Icons.cloud;
      } else if (code >= 51 && code <= 67) {
        condition = 'Rain';
        icon = Icons.umbrella;
      } else if (code >= 95) {
        condition = 'Storm';
        icon = Icons.flash_on;
      } else {
        condition = 'Unknown';
        icon = Icons.cloud_queue;
      }

      setState(() {
        city = 'Hanoi';
        temperature = '${temp.round()}°C';
        humidity = '$hum%';
        weather = condition;
        weatherIcon = icon;
      });
    } catch (e) {
      setState(() {
        weather = 'Error';
        temperature = '--';
        humidity = '--';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF4EA5FF), Color(0xFF7457FF)],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                city,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Icon(weatherIcon, color: Colors.white, size: 56),
              const SizedBox(height: 8),
              Text(
                weather,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                temperature,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Humidity: $humidity',
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

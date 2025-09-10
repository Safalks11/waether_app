import 'package:flutter/material.dart';
import 'package:weather_app/controller/weather_api_controller.dart';

import '../model/weather_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _cityController = TextEditingController();
  final _service = WeatherService();
  Weather? _weather;
  bool _isLoading = false;
  String? _error;

  Future<void> _search() async {
    final city = _cityController.text.trim();
    if (city.isEmpty) return;
    setState(() {
      _isLoading = true;
      _weather = null;
    });
    try {
      final weather = await _service.fetchWeather(city);
      setState(() {
        _weather = weather;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Weather App')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cityController,
              decoration: InputDecoration(labelText: 'Enter city'),
              onSubmitted: (_) => _search(),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: _isLoading ? null : _search,
              child: _isLoading ? const CircularProgressIndicator() : const Text('Search'),
            ),
            SizedBox(height: 50),
            if (_error != null) ...[Text('Error: $_error')],
            if (_weather != null) ...[
              Text('Temperature: ${_weather!.current.tempC}°C'),
              Text('Condition: ${_weather!.current.condition.text}'),
            ],
          ],
        ),
      ),
    );
  }
}

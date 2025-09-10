import 'dart:convert';

import 'package:weather_app/model/weather_model.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  Future<Weather> fetchWeather(String city) async {
    final uri = Uri.parse(
      'https://api.weatherapi.com/v1/current.json?key=1378faaa7ae14d52870121524251009&q=$city',
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to get weather: ${response.body}');
    }

    final data = jsonDecode(response.body);

    return Weather.fromJson(data);
  }
}

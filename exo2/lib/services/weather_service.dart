import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const String apiKey = 'API_KEY';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<WeatherModel> fetchWeather(String city) async {
    final url = Uri.parse('$baseUrl/forecast?q=$city&appid=$apiKey&units=metric&lang=fr');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List<dynamic> list = json['list'];
      
      final currentData = list[0];
      final cityName = json['city']['name'];

      
      List<WeatherModel> forecast = [];
      for (var i = 1; i <= 4; i++) {
        if (i < list.length) {
          forecast.add(WeatherModel.fromJson(list[i]));
        }
      }

      return WeatherModel(
        cityName: cityName,
        temperature: (currentData['main']['temp'] as num).toDouble(),
        description: currentData['weather'][0]['description'],
        icon: currentData['weather'][0]['icon'],
        humidity: currentData['main']['humidity'],
        windSpeed: (currentData['wind']['speed'] as num).toDouble(),
        date: DateTime.fromMillisecondsSinceEpoch(currentData['dt'] * 1000),
        forecast: forecast,
      );
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}

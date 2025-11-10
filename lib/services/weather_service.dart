import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/weather_model.dart';

/// Weather Service
///
/// Fetches real-time weather data from OpenWeatherMap API
class WeatherService {
  /// Get current weather for a city
  ///
  /// Parameters:
  /// - [city]: City name (e.g., "Nairobi", "Mombasa")
  /// - [units]: Temperature units (metric, imperial, standard)
  ///
  /// Returns:
  /// - WeatherData object or null if failed
  Future<WeatherData?> getCurrentWeather({
    String city = 'Nairobi',
    String units = 'metric',
  }) async {
    try {
      final url = ApiConfig.buildWeatherUrl(city: city, units: units);

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final weatherData = WeatherData.fromJson(data);
        return weatherData;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  /// Get weather forecast for a city
  ///
  /// Parameters:
  /// - [city]: City name
  /// - [units]: Temperature units
  ///
  /// Returns:
  /// - List of WeatherData for forecast or null if failed
  Future<List<WeatherData>?> getWeatherForecast({
    String city = 'Nairobi',
    String units = 'metric',
  }) async {
    try {
      final url = ApiConfig.buildForecastUrl(city: city, units: units);

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> forecastList = data['list'];

        return forecastList.map((item) => WeatherData.fromJson(item)).toList();
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  /// Get weather by coordinates
  ///
  /// Parameters:
  /// - [lat]: Latitude
  /// - [lon]: Longitude
  /// - [units]: Temperature units
  ///
  /// Returns:
  /// - WeatherData object or null if failed
  Future<WeatherData?> getWeatherByCoordinates({
    required double lat,
    required double lon,
    String units = 'metric',
  }) async {
    try {
      final url =
          '${ApiConfig.currentWeatherUrl}?lat=$lat&lon=$lon&appid=${ApiConfig.weatherApiKey}&units=$units';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return WeatherData.fromJson(data);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  /// Get weather icon URL
  ///
  /// Parameters:
  /// - [iconCode]: Icon code from API (e.g., "01d", "10n")
  ///
  /// Returns:
  /// - Full URL to weather icon
  String getWeatherIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }

  /// Get weather description emoji
  String getWeatherEmoji(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return '☀️';
      case 'clouds':
        return '☁️';
      case 'rain':
      case 'drizzle':
        return '🌧️';
      case 'thunderstorm':
        return '⛈️';
      case 'snow':
        return '❄️';
      case 'mist':
      case 'fog':
        return '🌫️';
      default:
        return '🌤️';
    }
  }
}

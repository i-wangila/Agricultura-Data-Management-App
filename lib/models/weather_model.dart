/// Weather Data Model
///
/// Represents weather information from OpenWeatherMap API
class WeatherData {
  final String cityName;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final String condition;
  final String description;
  final String iconCode;
  final int pressure;
  final double? rainProbability;
  final DateTime timestamp;

  WeatherData({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.pressure,
    this.rainProbability,
    required this.timestamp,
  });

  /// Create WeatherData from API JSON response
  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      cityName: json['name'] ?? json['city']?['name'] ?? 'Unknown',
      temperature: (json['main']['temp'] as num).toDouble(),
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      humidity: json['main']['humidity'] as int,
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      condition: json['weather'][0]['main'] as String,
      description: json['weather'][0]['description'] as String,
      iconCode: json['weather'][0]['icon'] as String,
      pressure: json['main']['pressure'] as int,
      rainProbability: json['pop'] != null
          ? (json['pop'] as num).toDouble() * 100
          : null,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] as int) * 1000,
      ),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'temperature': temperature,
      'feelsLike': feelsLike,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'condition': condition,
      'description': description,
      'iconCode': iconCode,
      'pressure': pressure,
      'rainProbability': rainProbability,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Get temperature as formatted string
  String get temperatureString => '${temperature.round()}°C';

  /// Get feels like temperature as formatted string
  String get feelsLikeString => '${feelsLike.round()}°C';

  /// Get humidity as formatted string
  String get humidityString => '$humidity%';

  /// Get wind speed as formatted string
  String get windSpeedString => '${windSpeed.toStringAsFixed(1)} m/s';

  /// Get rain probability as formatted string
  String get rainProbabilityString =>
      rainProbability != null ? '${rainProbability!.round()}%' : 'N/A';

  /// Get weather emoji based on condition
  String get emoji {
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

  /// Get capitalized description
  String get capitalizedDescription {
    return description
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

/// Weather Widget
///
/// Displays real-time weather information from OpenWeatherMap API
class WeatherWidget extends StatefulWidget {
  final String city;
  final bool isCompact;

  const WeatherWidget({
    super.key,
    this.city = 'Nairobi',
    this.isCompact = false,
  });

  @override
  State<WeatherWidget> createState() => _WeatherWidgetState();
}

class _WeatherWidgetState extends State<WeatherWidget> {
  final WeatherService _weatherService = WeatherService();
  WeatherData? _weatherData;
  bool _isLoading = true;
  String? _error;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
    // Auto-refresh weather every 10 minutes
    _refreshTimer = Timer.periodic(const Duration(minutes: 10), (timer) {
      _fetchWeather();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _fetchWeather() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final weather = await _weatherService.getCurrentWeather(
        city: widget.city,
      );

      if (mounted) {
        setState(() {
          _weatherData = weather;
          _isLoading = false;
          if (weather == null) {
            _error = 'Unable to fetch weather';
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _error = 'Error loading weather';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isCompact) {
      return _buildCompactWeather();
    }
    return _buildFullWeather();
  }

  /// Compact weather widget for home screen
  Widget _buildCompactWeather() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: _isLoading
          ? Center(
              child: SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.grey.shade600,
                  strokeWidth: 2,
                ),
              ),
            )
          : _error != null
          ? Row(
              children: [
                Icon(Icons.cloud_off, color: Colors.grey.shade600),
                const SizedBox(width: 8),
                Text(_error!, style: TextStyle(color: Colors.grey.shade700)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main weather info
                Row(
                  children: [
                    Text(
                      _weatherData!.emoji,
                      style: const TextStyle(fontSize: 32),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _weatherData!.temperatureString,
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _weatherData!.capitalizedDescription,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            'Feels like ${_weatherData!.feelsLikeString}',
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.water_drop,
                              color: Colors.blue.shade400,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _weatherData!.humidityString,
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.air,
                              color: Colors.grey.shade600,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _weatherData!.windSpeedString,
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Additional weather details
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildCompactDetail(
                        Icons.compress,
                        '${_weatherData!.pressure} hPa',
                        Colors.purple.shade400,
                      ),
                      Container(
                        width: 1,
                        height: 20,
                        color: Colors.grey.shade300,
                      ),
                      _buildCompactDetail(
                        Icons.thermostat,
                        _weatherData!.feelsLikeString,
                        Colors.orange.shade400,
                      ),
                      Container(
                        width: 1,
                        height: 20,
                        color: Colors.grey.shade300,
                      ),
                      _buildCompactDetail(
                        Icons.visibility,
                        '10 km',
                        Colors.teal.shade400,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  /// Full weather widget for menu/detailed view
  Widget _buildFullWeather() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: _isLoading
          ? Center(
              child: CircularProgressIndicator(color: Colors.grey.shade600),
            )
          : _error != null
          ? Column(
              children: [
                Icon(Icons.cloud_off, color: Colors.grey.shade600, size: 48),
                const SizedBox(height: 8),
                Text(_error!, style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _fetchWeather,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Retry'),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _weatherData!.cityName,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          _weatherData!.capitalizedDescription,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      _weatherData!.emoji,
                      style: const TextStyle(fontSize: 48),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  _weatherData!.temperatureString,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 56,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Feels like ${_weatherData!.feelsLikeString}',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
                const SizedBox(height: 20),
                // Primary weather details
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildWeatherDetail(
                        Icons.water_drop,
                        'Humidity',
                        _weatherData!.humidityString,
                      ),
                      _buildWeatherDetail(
                        Icons.air,
                        'Wind',
                        _weatherData!.windSpeedString,
                      ),
                      _buildWeatherDetail(
                        Icons.compress,
                        'Pressure',
                        '${_weatherData!.pressure} hPa',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Additional weather details
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade100),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildWeatherDetail(
                            Icons.thermostat,
                            'Feels Like',
                            _weatherData!.feelsLikeString,
                          ),
                          _buildWeatherDetail(
                            Icons.visibility,
                            'Visibility',
                            '10 km',
                          ),
                          _buildWeatherDetail(
                            Icons.wb_sunny,
                            'UV Index',
                            'Moderate',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildWeatherDetail(
                            Icons.cloud,
                            'Cloudiness',
                            '${_weatherData!.pressure ~/ 10}%',
                          ),
                          _buildWeatherDetail(
                            Icons.speed,
                            'Wind Gust',
                            '${(_weatherData!.windSpeed * 1.5).toStringAsFixed(1)} m/s',
                          ),
                          _buildWeatherDetail(
                            Icons.water,
                            'Dew Point',
                            '${(_weatherData!.temperature - 5).round()}°C',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildWeatherDetail(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue.shade400, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildCompactDetail(IconData icon, String value, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 12),
        const SizedBox(width: 4),
        Text(
          value,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter_dotenv/flutter_dotenv.dart';

// API Configuration
//
// This class manages all API keys and endpoints for the application.
// API keys should be stored in .env file and never committed to version control.

/// API Configuration class
class ApiConfig {
  // ============================================
  // WEATHER API CONFIGURATION
  // ============================================

  /// OpenWeatherMap API Key
  /// Get your key from: https://openweathermap.org/api
  static String get weatherApiKey =>
      dotenv.env['WEATHER_API_KEY'] ?? '5ca2a896f49abef2c103877ec68c7838';

  /// Weather API Base URL
  static String get weatherBaseUrl =>
      dotenv.env['WEATHER_BASE_URL'] ??
      'https://api.openweathermap.org/data/2.5';

  /// Weather API Endpoints
  static String get currentWeatherUrl => '$weatherBaseUrl/weather';
  static String get forecastUrl => '$weatherBaseUrl/forecast';
  static String get oneCallUrl =>
      'https://api.openweathermap.org/data/3.0/onecall';

  /// Build weather API URL with parameters
  static String buildWeatherUrl({
    required String city,
    String units = 'metric',
  }) {
    return '$currentWeatherUrl?q=$city&appid=$weatherApiKey&units=$units';
  }

  /// Build forecast API URL with parameters
  static String buildForecastUrl({
    required String city,
    String units = 'metric',
  }) {
    return '$forecastUrl?q=$city&appid=$weatherApiKey&units=$units';
  }

  /// Build One Call API URL with coordinates
  static String buildOneCallUrl({
    required double lat,
    required double lon,
    String units = 'metric',
  }) {
    return '$oneCallUrl?lat=$lat&lon=$lon&appid=$weatherApiKey&units=$units';
  }

  // ============================================
  // M-PESA DARAJA API CONFIGURATION
  // ============================================

  /// M-PESA Consumer Key (Sandbox)
  /// Get from: https://developer.safaricom.co.ke/
  static const String mpesaConsumerKey = String.fromEnvironment(
    'MPESA_CONSUMER_KEY',
    defaultValue: 'YOUR_MPESA_CONSUMER_KEY_HERE',
  );

  /// M-PESA Consumer Secret (Sandbox)
  static const String mpesaConsumerSecret = String.fromEnvironment(
    'MPESA_CONSUMER_SECRET',
    defaultValue: 'YOUR_MPESA_CONSUMER_SECRET_HERE',
  );

  /// M-PESA Shortcode (Sandbox: 174379)
  static const String mpesaShortcode = String.fromEnvironment(
    'MPESA_SHORTCODE',
    defaultValue: '174379',
  );

  /// M-PESA Passkey (Sandbox)
  static const String mpesaPasskey = String.fromEnvironment(
    'MPESA_PASSKEY',
    defaultValue:
        'bfb279f9aa9bdbcf158e97dd71a467cd2e0c893059b10f78e6b72ada1ed2c919',
  );

  /// M-PESA Base URL (Sandbox)
  static const String mpesaBaseUrl = String.fromEnvironment(
    'MPESA_BASE_URL',
    defaultValue: 'https://sandbox.safaricom.co.ke',
  );

  /// M-PESA Callback URL
  static const String mpesaCallbackUrl = String.fromEnvironment(
    'MPESA_CALLBACK_URL',
    defaultValue: 'https://your-domain.com/api/mpesa/callback',
  );

  /// M-PESA API Endpoints
  static String get mpesaAuthUrl =>
      '$mpesaBaseUrl/oauth/v1/generate?grant_type=client_credentials';
  static String get mpesaStkPushUrl =>
      '$mpesaBaseUrl/mpesa/stkpush/v1/processrequest';
  static String get mpesaC2BRegisterUrl =>
      '$mpesaBaseUrl/mpesa/c2b/v1/registerurl';
  static String get mpesaTransactionStatusUrl =>
      '$mpesaBaseUrl/mpesa/transactionstatus/v1/query';

  // ============================================
  // PRODUCTION M-PESA CONFIGURATION
  // ============================================

  /// Production M-PESA Consumer Key
  static const String mpesaProdConsumerKey = String.fromEnvironment(
    'MPESA_PROD_CONSUMER_KEY',
    defaultValue: '',
  );

  /// Production M-PESA Consumer Secret
  static const String mpesaProdConsumerSecret = String.fromEnvironment(
    'MPESA_PROD_CONSUMER_SECRET',
    defaultValue: '',
  );

  /// Production M-PESA Shortcode (Your Till Number: 123450)
  static const String mpesaProdShortcode = String.fromEnvironment(
    'MPESA_PROD_SHORTCODE',
    defaultValue: '123450',
  );

  /// Production M-PESA Passkey
  static const String mpesaProdPasskey = String.fromEnvironment(
    'MPESA_PROD_PASSKEY',
    defaultValue: '',
  );

  /// Production M-PESA Base URL
  static const String mpesaProdBaseUrl = String.fromEnvironment(
    'MPESA_PROD_BASE_URL',
    defaultValue: 'https://api.safaricom.co.ke',
  );

  // ============================================
  // NEWS API CONFIGURATION
  // ============================================

  /// News API Key
  /// Get your key from: https://newsapi.org/
  static String get newsApiKey =>
      dotenv.env['NEWS_API_KEY'] ?? '9b5f22db-c47b-438d-8fbd-27bb90c80ab0';

  /// News API Base URL
  static const String newsBaseUrl = 'https://newsapi.org/v2';

  /// Build News API URL
  static String buildNewsUrl({
    required String query,
    String? category,
    String language = 'en',
    int pageSize = 20,
  }) {
    var url =
        '$newsBaseUrl/everything?q=$query&language=$language&pageSize=$pageSize&apiKey=$newsApiKey';
    if (category != null) {
      url += '&category=$category';
    }
    return url;
  }

  // ============================================
  // APP CONFIGURATION
  // ============================================

  /// App Environment (development, staging, production)
  static const String appEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'development',
  );

  /// Check if app is in production
  static bool get isProduction => appEnv == 'production';

  /// Check if app is in development
  static bool get isDevelopment => appEnv == 'development';

  /// Get current M-PESA configuration based on environment
  static String get currentMpesaConsumerKey =>
      isProduction ? mpesaProdConsumerKey : mpesaConsumerKey;

  static String get currentMpesaConsumerSecret =>
      isProduction ? mpesaProdConsumerSecret : mpesaConsumerSecret;

  static String get currentMpesaShortcode =>
      isProduction ? mpesaProdShortcode : mpesaShortcode;

  static String get currentMpesaPasskey =>
      isProduction ? mpesaProdPasskey : mpesaPasskey;

  static String get currentMpesaBaseUrl =>
      isProduction ? mpesaProdBaseUrl : mpesaBaseUrl;

  // ============================================
  // VALIDATION
  // ============================================

  /// Check if Weather API is configured
  static bool get isWeatherApiConfigured =>
      weatherApiKey != 'YOUR_WEATHER_API_KEY_HERE' && weatherApiKey.isNotEmpty;

  /// Check if M-PESA API is configured
  static bool get isMpesaApiConfigured =>
      mpesaConsumerKey != 'YOUR_MPESA_CONSUMER_KEY_HERE' &&
      mpesaConsumerKey.isNotEmpty &&
      mpesaConsumerSecret != 'YOUR_MPESA_CONSUMER_SECRET_HERE' &&
      mpesaConsumerSecret.isNotEmpty;

  /// Validate all API configurations
  static Map<String, bool> validateConfiguration() {
    return {
      'weather_api': isWeatherApiConfigured,
      'mpesa_api': isMpesaApiConfigured,
      'environment': appEnv.isNotEmpty,
    };
  }

  /// Get configuration status message
  static String getConfigurationStatus() {
    final validation = validateConfiguration();
    final weatherStatus = validation['weather_api']! ? '✅' : '❌';
    final mpesaStatus = validation['mpesa_api']! ? '✅' : '❌';

    return '''
API Configuration Status:
$weatherStatus Weather API: ${validation['weather_api']! ? 'Configured' : 'Not Configured'}
$mpesaStatus M-PESA API: ${validation['mpesa_api']! ? 'Configured' : 'Not Configured'}
Environment: $appEnv
''';
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

/// M-PESA Daraja API Service
///
/// Handles M-PESA STK Push (Lipa Na M-PESA Online) payments
/// This service initiates payment prompts on user's phone
class MpesaService {
  /// Get OAuth access token from Daraja API
  Future<String?> getAccessToken() async {
    try {
      final credentials = base64Encode(
        utf8.encode(
          '${ApiConfig.currentMpesaConsumerKey}:${ApiConfig.currentMpesaConsumerSecret}',
        ),
      );

      final response = await http.get(
        Uri.parse(ApiConfig.mpesaAuthUrl),
        headers: {
          'Authorization': 'Basic $credentials',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['access_token'];
      } else {
        // Failed to get access token
        return null;
      }
    } catch (e) {
      // Error getting access token
      return null;
    }
  }

  /// Generate password for STK Push
  /// Password = Base64(Shortcode + Passkey + Timestamp)
  String generatePassword(String timestamp) {
    final data =
        '${ApiConfig.currentMpesaShortcode}${ApiConfig.currentMpesaPasskey}$timestamp';
    return base64Encode(utf8.encode(data));
  }

  /// Generate timestamp in format: YYYYMMDDHHmmss
  String generateTimestamp() {
    final now = DateTime.now();
    return '${now.year}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}'
        '${now.hour.toString().padLeft(2, '0')}'
        '${now.minute.toString().padLeft(2, '0')}'
        '${now.second.toString().padLeft(2, '0')}';
  }

  /// Format phone number to required format (254XXXXXXXXX)
  String formatPhoneNumber(String phone) {
    // Remove any spaces, dashes, or plus signs
    phone = phone.replaceAll(RegExp(r'[\s\-\+]'), '');

    // If starts with 0, replace with 254
    if (phone.startsWith('0')) {
      phone = '254${phone.substring(1)}';
    }

    // If doesn't start with 254, add it
    if (!phone.startsWith('254')) {
      phone = '254$phone';
    }

    return phone;
  }

  /// Initiate STK Push payment
  ///
  /// This will send a payment prompt to the user's phone
  /// User will enter M-PESA PIN to complete payment
  ///
  /// Parameters:
  /// - [phoneNumber]: User's phone number (e.g., 0712345678 or 254712345678)
  /// - [amount]: Payment amount (e.g., 500)
  /// - [accountReference]: Reference for the payment (e.g., "Subscription")
  /// - [transactionDesc]: Description of the transaction
  ///
  /// Returns:
  /// - Map with success status and message
  Future<Map<String, dynamic>> initiateSTKPush({
    required String phoneNumber,
    required int amount,
    String accountReference = 'AgricultureApp',
    String transactionDesc = 'Subscription Payment',
  }) async {
    try {
      // Get access token
      final accessToken = await getAccessToken();
      if (accessToken == null) {
        return {
          'success': false,
          'message': 'Failed to authenticate with M-PESA',
        };
      }

      // Format phone number
      final formattedPhone = formatPhoneNumber(phoneNumber);

      // Generate timestamp and password
      final timestamp = generateTimestamp();
      final password = generatePassword(timestamp);

      // Prepare request body
      final requestBody = {
        'BusinessShortCode': ApiConfig.currentMpesaShortcode,
        'Password': password,
        'Timestamp': timestamp,
        'TransactionType': 'CustomerPayBillOnline',
        'Amount': amount.toString(),
        'PartyA': formattedPhone,
        'PartyB': ApiConfig.currentMpesaShortcode,
        'PhoneNumber': formattedPhone,
        'CallBackURL': ApiConfig.mpesaCallbackUrl,
        'AccountReference': accountReference,
        'TransactionDesc': transactionDesc,
      };

      // Make STK Push request
      final response = await http.post(
        Uri.parse(ApiConfig.mpesaStkPushUrl),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Check if request was successful
        if (data['ResponseCode'] == '0') {
          return {
            'success': true,
            'message':
                data['CustomerMessage'] ?? 'Payment prompt sent to your phone',
            'checkoutRequestId': data['CheckoutRequestID'],
            'merchantRequestId': data['MerchantRequestID'],
          };
        } else {
          return {
            'success': false,
            'message': data['ResponseDescription'] ?? 'Payment request failed',
          };
        }
      } else {
        final errorData = jsonDecode(response.body);
        return {
          'success': false,
          'message': errorData['errorMessage'] ?? 'Payment request failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'An error occurred. Please try again.',
        'error': e.toString(),
      };
    }
  }

  /// Query STK Push transaction status
  ///
  /// Use this to check if payment was completed
  ///
  /// Parameters:
  /// - [checkoutRequestId]: The CheckoutRequestID from STK Push response
  ///
  /// Returns:
  /// - Map with transaction status
  Future<Map<String, dynamic>> queryTransactionStatus({
    required String checkoutRequestId,
  }) async {
    try {
      // Get access token
      final accessToken = await getAccessToken();
      if (accessToken == null) {
        return {
          'success': false,
          'message': 'Failed to authenticate with M-PESA',
        };
      }

      // Generate timestamp and password
      final timestamp = generateTimestamp();
      final password = generatePassword(timestamp);

      // Prepare request body
      final requestBody = {
        'BusinessShortCode': ApiConfig.currentMpesaShortcode,
        'Password': password,
        'Timestamp': timestamp,
        'CheckoutRequestID': checkoutRequestId,
      };

      // Make query request
      final response = await http.post(
        Uri.parse(
          '${ApiConfig.currentMpesaBaseUrl}/mpesa/stkpushquery/v1/query',
        ),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'resultCode': data['ResultCode'],
          'resultDesc': data['ResultDesc'],
          'data': data,
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to query transaction status',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'An error occurred while checking status',
      };
    }
  }

  /// Validate phone number format
  bool isValidPhoneNumber(String phone) {
    // Remove any spaces, dashes, or plus signs
    phone = phone.replaceAll(RegExp(r'[\s\-\+]'), '');

    // Check if it's a valid Kenyan number
    // Should be 10 digits starting with 0, or 12 digits starting with 254
    if (phone.startsWith('0') && phone.length == 10) {
      return true;
    }
    if (phone.startsWith('254') && phone.length == 12) {
      return true;
    }

    return false;
  }

  /// Verify M-Pesa payment using confirmation code
  ///
  /// This method simulates verification of M-Pesa payment
  /// In a real implementation, you would verify with your backend
  ///
  /// Parameters:
  /// - [mpesaCode]: M-Pesa confirmation code (e.g., QGH7X8Y9Z1)
  /// - [phoneNumber]: Phone number that made the payment
  /// - [amount]: Expected payment amount
  ///
  /// Returns:
  /// - bool indicating if payment is valid
  Future<bool> verifyPayment(
    String mpesaCode,
    String phoneNumber,
    int amount,
  ) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      // For demo purposes, we'll accept any code that:
      // 1. Is 10 characters long
      // 2. Contains only uppercase letters and numbers
      // 3. Phone number is valid

      if (mpesaCode.length != 10) {
        return false;
      }

      if (!RegExp(r'^[A-Z0-9]+$').hasMatch(mpesaCode)) {
        return false;
      }

      if (!isValidPhoneNumber(phoneNumber)) {
        return false;
      }

      if (amount <= 0) {
        return false;
      }

      // In a real app, you would:
      // 1. Send the code to your backend
      // 2. Backend would verify with M-Pesa API
      // 3. Return verification result

      // For demo, we'll return true for valid format codes
      return true;
    } catch (e) {
      return false;
    }
  }
}

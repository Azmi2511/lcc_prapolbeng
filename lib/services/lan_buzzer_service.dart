import 'package:http/http.dart' as http;
import 'dart:convert';

class LANBuzzerService {
  static const String _lanServerUrl =
      'http://192.168.1.10:3000'; // Ubah IP sesuai kebutuhan

  /// Register buzzer team ke LAN server
  Future<bool> registerBuzzer({
    required String teamId,
    required String token,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_lanServerUrl/auth/register-buzzer'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'teamId': teamId, 'token': token}),
          )
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['success'] ?? false;
      }
      return false;
    } catch (e) {
      print('Error registering buzzer: $e');
      return false;
    }
  }

  /// Unregister buzzer dari LAN server
  Future<bool> unregisterBuzzer({required String teamId}) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_lanServerUrl/auth/unregister-buzzer'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'teamId': teamId}),
          )
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['success'] ?? false;
      }
      return false;
    } catch (e) {
      print('Error unregistering buzzer: $e');
      return false;
    }
  }

  /// Press buzzer dengan validasi token
  Future<bool> pressBuzzer({
    required String teamId,
    required String token,
  }) async {
    try {
      final response = await http
          .get(Uri.parse('$_lanServerUrl/buzz?team=$teamId&token=$token'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['success'] ?? false;
      }
      return false;
    } catch (e) {
      print('Error pressing buzzer: $e');
      return false;
    }
  }

  /// Get current buzzer status
  Future<Map<String, dynamic>?> getStatus() async {
    try {
      final response = await http
          .get(Uri.parse('$_lanServerUrl/status'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      print('Error getting buzzer status: $e');
      return null;
    }
  }

  /// Reset buzzer (admin only)
  Future<bool> resetBuzzer() async {
    try {
      final response = await http
          .get(Uri.parse('$_lanServerUrl/reset'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['success'] ?? false;
      }
      return false;
    } catch (e) {
      print('Error resetting buzzer: $e');
      return false;
    }
  }
}

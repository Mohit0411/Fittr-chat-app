import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import '../models/auth_response.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';
import '../models/user.dart';

class ApiClient {
  final Dio _dio;
  final Logger _logger;

  ApiClient(this._dio, this._logger);

  // ========================================
  // Auth Endpoints
  // ========================================

  /// Login with email and password
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: request.toJson(),
      );
      return AuthResponse.fromJson(response.data);
    } catch (e) {
      _logger.e('Login failed', error: e);
      rethrow;
    }
  }

  /// Register a new user
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _dio.post(
        '/auth/register',
        data: request.toJson(),
      );
      return AuthResponse.fromJson(response.data);
    } catch (e) {
      _logger.e('Registration failed', error: e);
      rethrow;
    }
  }

  /// Logout current user
  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } catch (e) {
      _logger.e('Logout failed', error: e);
      rethrow;
    }
  }

  /// Refresh access token
  Future<AuthResponse> refreshToken(String refreshToken) async {
    try {
      final response = await _dio.post(
        '/auth/refresh',
        data: {'refreshToken': refreshToken},
      );
      return AuthResponse.fromJson(response.data);
    } catch (e) {
      _logger.e('Token refresh failed', error: e);
      rethrow;
    }
  }

  /// Get current authenticated user
  Future<User> getCurrentUser() async {
    try {
      final response = await _dio.get('/users/me');
      return User.fromJson(response.data);
    } catch (e) {
      _logger.e('Get current user failed', error: e);
      rethrow;
    }
  }

  // ========================================
  // User Endpoints
  // ========================================

  /// Get user by ID
  Future<User> getUser(String userId) async {
    try {
      final response = await _dio.get('/users/$userId');
      return User.fromJson(response.data);
    } catch (e) {
      _logger.e('Get user failed', error: e);
      rethrow;
    }
  }

  /// Update current user profile
  Future<User> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _dio.patch('/users/me', data: data);
      return User.fromJson(response.data);
    } catch (e) {
      _logger.e('Update profile failed', error: e);
      rethrow;
    }
  }

  // ========================================
  // Channel Endpoints (Placeholder)
  // ========================================

  /// Get list of channels
  Future<List<Map<String, dynamic>>> getChannels({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get(
        '/channels',
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );
      return List<Map<String, dynamic>>.from(response.data);
    } catch (e) {
      _logger.e('Get channels failed', error: e);
      rethrow;
    }
  }

  /// Get channel by ID
  Future<Map<String, dynamic>> getChannel(String channelId) async {
    try {
      final response = await _dio.get('/channels/$channelId');
      return response.data;
    } catch (e) {
      _logger.e('Get channel failed', error: e);
      rethrow;
    }
  }

  /// Create a new channel
  Future<Map<String, dynamic>> createChannel(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/channels', data: data);
      return response.data;
    } catch (e) {
      _logger.e('Create channel failed', error: e);
      rethrow;
    }
  }

  /// Update channel
  Future<Map<String, dynamic>> updateChannel(
    String channelId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await _dio.patch('/channels/$channelId', data: data);
      return response.data;
    } catch (e) {
      _logger.e('Update channel failed', error: e);
      rethrow;
    }
  }

  /// Delete channel
  Future<void> deleteChannel(String channelId) async {
    try {
      await _dio.delete('/channels/$channelId');
    } catch (e) {
      _logger.e('Delete channel failed', error: e);
      rethrow;
    }
  }

  // ========================================
  // Message Endpoints (Placeholder)
  // ========================================

  /// Get messages for a channel
  Future<List<Map<String, dynamic>>> getMessages(
    String channelId, {
    int? before,
    int limit = 50,
  }) async {
    try {
      final response = await _dio.get(
        '/channels/$channelId/messages',
        queryParameters: {
          if (before != null) 'before': before,
          'limit': limit,
        },
      );
      return List<Map<String, dynamic>>.from(response.data);
    } catch (e) {
      _logger.e('Get messages failed', error: e);
      rethrow;
    }
  }

  /// Send a message to a channel
  Future<Map<String, dynamic>> sendMessage(
    String channelId,
    String content,
  ) async {
    try {
      final response = await _dio.post(
        '/channels/$channelId/messages',
        data: {'content': content},
      );
      return response.data;
    } catch (e) {
      _logger.e('Send message failed', error: e);
      rethrow;
    }
  }

  /// Delete a message
  Future<void> deleteMessage(String channelId, String messageId) async {
    try {
      await _dio.delete('/channels/$channelId/messages/$messageId');
    } catch (e) {
      _logger.e('Delete message failed', error: e);
      rethrow;
    }
  }

  /// Edit a message
  Future<Map<String, dynamic>> editMessage(
    String channelId,
    String messageId,
    String content,
  ) async {
    try {
      final response = await _dio.patch(
        '/channels/$channelId/messages/$messageId',
        data: {'content': content},
      );
      return response.data;
    } catch (e) {
      _logger.e('Edit message failed', error: e);
      rethrow;
    }
  }
}

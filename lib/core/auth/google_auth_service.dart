import 'dart:convert';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dio/dio.dart';

/// Handles Google Cloud Service Account authentication.
/// Exchanges a signed RS256 JWT for a short-lived OAuth2 Bearer token,
/// then caches it until 5 minutes before expiry to avoid redundant requests.
class GoogleAuthService {
  static const String _tokenEndpoint = 'https://oauth2.googleapis.com/token';
  static const String _cloudPlatformScope =
      'https://www.googleapis.com/auth/cloud-platform';

  final Dio _dio;

  // Cached token state
  String? _cachedToken;
  DateTime? _tokenExpiry;

  GoogleAuthService() : _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  /// Returns a valid Bearer access token for the given service account credentials JSON.
  /// Uses an in-memory cache; refreshes automatically when within 5 minutes of expiry.
  Future<String> getAccessToken(String credentialsJson) async {
    if (_isCachedTokenValid()) {
      return _cachedToken!;
    }
    return _fetchNewToken(credentialsJson);
  }

  /// Checks whether the currently cached token is still usable
  /// (i.e., it exists and expires more than 5 minutes from now).
  bool _isCachedTokenValid() {
    if (_cachedToken == null || _tokenExpiry == null) return false;
    final buffer = DateTime.now().add(const Duration(minutes: 5));
    return _tokenExpiry!.isAfter(buffer);
  }

  /// Creates and signs a JWT, then exchanges it for an OAuth2 access token.
  Future<String> _fetchNewToken(String credentialsJson) async {
    final credentials = _parseCredentials(credentialsJson);

    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final expiry = now + 3600; // 1-hour token lifetime (Google maximum)

    // Build the JWT claim set per RFC 7523
    final jwt = JWT(
      {
        'iss': credentials['client_email'],
        'scope': _cloudPlatformScope,
        'aud': _tokenEndpoint,
        'iat': now,
        'exp': expiry,
      },
    );

    // Sign with the service account's RSA private key using RS256
    final signedJwt = jwt.sign(
      RSAPrivateKey(credentials['private_key'] as String),
      algorithm: JWTAlgorithm.RS256,
    );

    // Exchange signed JWT for an OAuth2 Bearer token
    final response = await _dio.post(
      _tokenEndpoint,
      data: {
        'grant_type': 'urn:ietf:params:oauth:grant-type:jwt-bearer',
        'assertion': signedJwt,
      },
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
      ),
    );

    final accessToken = response.data['access_token'] as String;
    final expiresIn = response.data['expires_in'] as int? ?? 3600;

    // Cache the token
    _cachedToken = accessToken;
    _tokenExpiry = DateTime.now().add(Duration(seconds: expiresIn));

    return accessToken;
  }

  /// Parses the service account JSON string into a map.
  Map<String, dynamic> _parseCredentials(String credentialsJson) {
    try {
      final Map<String, dynamic> parsed = jsonDecode(credentialsJson);
      if (parsed['type'] != 'service_account') {
        throw const FormatException(
          'Invalid credentials: expected a service_account JSON key file.',
        );
      }
      if (parsed['private_key'] == null || parsed['client_email'] == null) {
        throw const FormatException(
          'Invalid credentials: missing private_key or client_email.',
        );
      }
      return parsed;
    } catch (e) {
      throw FormatException('Failed to parse service account credentials: $e');
    }
  }

  /// Clears the cached token, forcing re-authentication on the next call.
  void invalidateCache() {
    _cachedToken = null;
    _tokenExpiry = null;
  }
}

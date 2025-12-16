import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/weather_model.dart';
import '../models/aqi_model.dart';
import 'api_cache_service.dart';

class ApiService {
  static final ApiCacheService _cache = ApiCacheService();
  // Get API keys from environment variables
  static String get _openWeatherMapApiKey {
    final key = dotenv.env['OPENWEATHERMAP_API_KEY'] ?? 'YOUR_OPENWEATHERMAP_API_KEY';
    print('OpenWeatherMap API Key: ${key.length > 10 ? key.substring(0, 10) + "..." : "NOT_FOUND"}');
    return key;
  }
  
  static String get _aqicnToken {
    final key = dotenv.env['AQICN_API_KEY'] ?? 'YOUR_AQICN_TOKEN';
    print('AQICN API Key: ${key.length > 10 ? key.substring(0, 10) + "..." : "NOT_FOUND"}');
    return key;
  }

  // OpenWeatherMap API endpoint
  static const String _weatherBaseUrl = 'https://api.openweathermap.org/data/2.5/weather';
  
  // AQICN API endpoint
  static const String _aqiBaseUrl = 'https://api.waqi.info/feed/geo';

  // Fetch weather data from OpenWeatherMap (with offline cache)
  static Future<WeatherModel> fetchWeather(double lat, double lon, {bool forceRefresh = false}) async {
    final cacheKey = 'weather_${lat.toStringAsFixed(2)}_${lon.toStringAsFixed(2)}';
    
    try {
      // Check if dotenv is initialized
      if (!dotenv.isInitialized) {
        debugPrint('Dotenv not initialized, attempting to load...');
        await dotenv.load(fileName: ".env");
      }
      
      if (_openWeatherMapApiKey == 'YOUR_OPENWEATHERMAP_API_KEY') {
        throw Exception('Please set your OpenWeatherMap API key in .env file');
      }

      final url = '$_weatherBaseUrl?lat=$lat&lon=$lon&appid=$_openWeatherMapApiKey&units=metric';
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        // Cache the response
        await _cache.saveResponse(cacheKey, response.body);
        final Map<String, dynamic> data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        // Try cache on non-200
        if (!forceRefresh) {
          final cached = _cache.getResponse(cacheKey);
          if (cached != null) {
            debugPrint('Using cached weather data');
            return WeatherModel.fromJson(json.decode(cached));
          }
        }
        throw Exception('Failed to fetch weather data: ${response.statusCode}');
      }
    } on SocketException catch (_) {
      // Offline: use cache
      final cached = _cache.getResponse(cacheKey);
      if (cached != null) {
        debugPrint('Offline: Using cached weather data');
        return WeatherModel.fromJson(json.decode(cached));
      }
      throw Exception('No internet and no cached weather data');
    } catch (e) {
      // Other errors: try cache
      if (!forceRefresh) {
        final cached = _cache.getResponse(cacheKey);
        if (cached != null) {
          debugPrint('Error occurred, using cached weather data: $e');
          return WeatherModel.fromJson(json.decode(cached));
        }
      }
      throw Exception('Weather API error: $e');
    }
  }

  // Fetch AQI data from AQICN (with offline cache)
  static Future<AqiModel> fetchAqi(double lat, double lon, {bool forceRefresh = false}) async {
    final cacheKey = 'aqi_${lat.toStringAsFixed(2)}_${lon.toStringAsFixed(2)}';
    
    try {
      // Check if dotenv is initialized
      if (!dotenv.isInitialized) {
        debugPrint('Dotenv not initialized, attempting to load...');
        await dotenv.load(fileName: ".env");
      }
      
      if (_aqicnToken == 'YOUR_AQICN_TOKEN') {
        throw Exception('Please set your AQICN API key in .env file');
      }

      final url = '$_aqiBaseUrl:$lat;$lon/?token=$_aqicnToken';
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        
        if (data['status'] == 'ok') {
          // Cache the response
          await _cache.saveResponse(cacheKey, response.body);
          return AqiModel.fromJson(data);
        } else {
          throw Exception('AQI API returned error: ${data['data']}');
        }
      } else {
        // Try cache on non-200
        if (!forceRefresh) {
          final cached = _cache.getResponse(cacheKey);
          if (cached != null) {
            debugPrint('Using cached AQI data');
            return AqiModel.fromJson(json.decode(cached));
          }
        }
        throw Exception('Failed to fetch AQI data: ${response.statusCode}');
      }
    } on SocketException catch (_) {
      // Offline: use cache
      final cached = _cache.getResponse(cacheKey);
      if (cached != null) {
        debugPrint('Offline: Using cached AQI data');
        return AqiModel.fromJson(json.decode(cached));
      }
      throw Exception('No internet and no cached AQI data');
    } catch (e) {
      // Other errors: try cache
      if (!forceRefresh) {
        final cached = _cache.getResponse(cacheKey);
        if (cached != null) {
          debugPrint('Error occurred, using cached AQI data: $e');
          return AqiModel.fromJson(json.decode(cached));
        }
      }
      throw Exception('AQI API error: $e');
    }
  }

  // Method to validate API keys
  static Future<bool> validateApiKeys() async {
    try {
      // Test with a known location (New York)
      await fetchWeather(40.7128, -74.0060, forceRefresh: true);
      return true;
    } catch (e) {
      debugPrint('API key validation failed: $e');
      return false;
    }
  }

  // Method to check if API keys are configured
  static bool get areApiKeysConfigured {
    return _openWeatherMapApiKey != 'YOUR_OPENWEATHERMAP_API_KEY' &&
           _aqicnToken != 'YOUR_AQICN_TOKEN';
  }
}

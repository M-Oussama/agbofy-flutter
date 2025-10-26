import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Service pour gérer le mode hors ligne de l'application
class OfflineService {
  static const String _CACHED_DATA_KEY = 'cached_data';
  static const String _LAST_SYNC_KEY = 'last_sync_timestamp';
  
  /// Vérifie si l'appareil est connecté à Internet
  static Future<bool> isConnected() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }
  
  /// Sauvegarde des données en cache local
  static Future<bool> cacheData(String key, dynamic data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      Map<String, dynamic> allCachedData = await _getAllCachedData();
      
      allCachedData[key] = data;
      await prefs.setString(_CACHED_DATA_KEY, jsonEncode(allCachedData));
      await _updateLastSyncTime();
      return true;
    } catch (e) {
      print('Erreur lors de la mise en cache des données: $e');
      return false;
    }
  }
  
  /// Récupère des données du cache local
  static Future<dynamic> getCachedData(String key) async {
    try {
      Map<String, dynamic> allCachedData = await _getAllCachedData();
      return allCachedData[key];
    } catch (e) {
      print('Erreur lors de la récupération des données en cache: $e');
      return null;
    }
  }
  
  /// Récupère toutes les données en cache
  static Future<Map<String, dynamic>> _getAllCachedData() async {
    final prefs = await SharedPreferences.getInstance();
    String? cachedDataString = prefs.getString(_CACHED_DATA_KEY);
    
    if (cachedDataString == null || cachedDataString.isEmpty) {
      return {};
    }
    
    try {
      return Map<String, dynamic>.from(jsonDecode(cachedDataString));
    } catch (e) {
      print('Erreur lors du décodage des données en cache: $e');
      return {};
    }
  }
  
  /// Met à jour le timestamp de la dernière synchronisation
  static Future<void> _updateLastSyncTime() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_LAST_SYNC_KEY, DateTime.now().millisecondsSinceEpoch);
  }
  
  /// Récupère le timestamp de la dernière synchronisation
  static Future<DateTime?> getLastSyncTime() async {
    final prefs = await SharedPreferences.getInstance();
    int? timestamp = prefs.getInt(_LAST_SYNC_KEY);
    
    if (timestamp == null) {
      return null;
    }
    
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }
  
  /// Efface toutes les données en cache
  static Future<bool> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_CACHED_DATA_KEY);
      return true;
    } catch (e) {
      print('Erreur lors de la suppression du cache: $e');
      return false;
    }
  }
  
  /// Vérifie si des données sont disponibles en cache pour une clé spécifique
  static Future<bool> hasCachedData(String key) async {
    Map<String, dynamic> allCachedData = await _getAllCachedData();
    return allCachedData.containsKey(key) && allCachedData[key] != null;
  }
}

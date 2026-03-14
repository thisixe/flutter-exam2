import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';

/// Hive-based cache for Gemini API responses.
/// Caches AI analysis results to reduce redundant API calls.
class HiveCache {
  static const String _boxName = 'ai_cache';
  late Box<String> _box;

  Future<void> init() async {
    _box = await Hive.openBox<String>(_boxName);
  }

  /// Get cached analysis result for a given OCR text hash
  String? getCachedAnalysis(String ocrText) {
    final key = _generateKey(ocrText);
    return _box.get(key);
  }

  /// Cache an analysis result
  Future<void> cacheAnalysis(String ocrText, Map<String, dynamic> result) async {
    final key = _generateKey(ocrText);
    await _box.put(key, jsonEncode(result));
  }

  /// Get cached result as Map
  Map<String, dynamic>? getCachedAnalysisAsMap(String ocrText) {
    final cached = getCachedAnalysis(ocrText);
    if (cached == null) return null;
    try {
      return jsonDecode(cached) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  /// Clear all cached data
  Future<void> clearCache() async {
    await _box.clear();
  }

  String _generateKey(String ocrText) {
    // Simple hash of the OCR text to use as cache key
    return ocrText.hashCode.toString();
  }
}

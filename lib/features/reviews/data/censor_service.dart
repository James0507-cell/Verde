import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../core/config/app_config.dart';

/// Image moderation service that checks images for inappropriate content.
class CensorService {
  CensorService._();

  static final CensorService _instance = CensorService._();
  factory CensorService() => _instance;

  Future<CensorResult> checkImage(File imageFile) async {
    try {
      final uri = Uri.parse('${AppConfig.censorServiceUrl}/predict');
      final request = http.MultipartRequest('POST', uri);
      request.files.add(
        await http.MultipartFile.fromPath('file', imageFile.path),
      );

      final client = http.Client();
      try {
        final streamed =
            await client.send(request).timeout(const Duration(seconds: 15));
        final response = await http.Response.fromStream(streamed);

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body) as Map<String, dynamic>;
          return CensorResult.fromJson(data);
        }
        debugPrint('CensorService: HTTP ${response.statusCode} — ${response.body}');
        return const CensorResult.safe();
      } finally {
        client.close();
      }
    } catch (e) {
      debugPrint('CensorService error: $e');
      return const CensorResult.safe();
    }
  }
}

class CensorResult {
  final bool safe;
  final String? reason;
  final double? score;

  const CensorResult({required this.safe, this.reason, this.score});

  const CensorResult.safe()
      : safe = true,
        reason = null,
        score = null;

  factory CensorResult.fromJson(Map<String, dynamic> json) => CensorResult(
        safe: json['status'] == 'SAFE',
        reason: json['reason'] as String?,
        score: (json['score'] as num?)?.toDouble(),
      );
}

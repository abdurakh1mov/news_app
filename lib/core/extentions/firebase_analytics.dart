import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:news_app/core/utils/all_imports.dart';

extension FirebaseAnalyticsExtension on BuildContext {
  /// Log event with optional parameters
  Future<void> logEvent(
    String eventName, {
    Map<String, Object>? parameters,
  }) async {
    try {
      await FirebaseAnalytics.instance.logEvent(
        name: eventName,
        parameters: parameters,
      );
    } catch (e) {
      // Handle analytics error silently
      debugPrint('Analytics error: $e');
    }
  }
}

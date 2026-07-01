/// Service Firebase Cloud Messaging — préparé pour V2.
///
/// Pour activer :
/// 1. Configurer Firebase dans le projet
/// 2. Ajouter firebase_core et firebase_messaging au pubspec
/// 3. Implémenter les méthodes ci-dessous
class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  Future<void> initialize({
    required void Function(String trendId) onTrendNotification,
  }) async {
    // V2: Firebase.initializeApp()
    // V2: Demander permission, récupérer token, écouter messages
  }

  Future<void> registerToken({
    required String deviceToken,
    required String platform,
    required String countryCode,
    required List<String> categories,
  }) async {
    // V2: POST /api/notifications/token
  }

  Future<String?> getDeviceToken() async {
    // V2: FirebaseMessaging.instance.getToken()
    return null;
  }
}

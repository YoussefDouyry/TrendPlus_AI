class UserPreferences {
  final String mainCountryCode;
  final String languageCode;
  final List<String> preferredCategories;
  final bool notificationsEnabled;
  final bool darkModeEnabled;

  const UserPreferences({
    required this.mainCountryCode,
    required this.languageCode,
    required this.preferredCategories,
    required this.notificationsEnabled,
    required this.darkModeEnabled,
  });

  factory UserPreferences.defaults() {
    return const UserPreferences(
      mainCountryCode: 'WORLD',
      languageCode: 'fr',
      preferredCategories: ['TECHNOLOGY', 'ECONOMY'],
      notificationsEnabled: false,
      darkModeEnabled: false,
    );
  }

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      mainCountryCode: json['mainCountryCode'] as String? ?? 'WORLD',
      languageCode: json['languageCode'] as String? ?? 'fr',
      preferredCategories: List<String>.from(
        json['preferredCategories'] as List? ?? [],
      ),
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? false,
      darkModeEnabled: json['darkModeEnabled'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'mainCountryCode': mainCountryCode,
        'languageCode': languageCode,
        'preferredCategories': preferredCategories,
        'notificationsEnabled': notificationsEnabled,
        'darkModeEnabled': darkModeEnabled,
      };

  UserPreferences copyWith({
    String? mainCountryCode,
    String? languageCode,
    List<String>? preferredCategories,
    bool? notificationsEnabled,
    bool? darkModeEnabled,
  }) {
    return UserPreferences(
      mainCountryCode: mainCountryCode ?? this.mainCountryCode,
      languageCode: languageCode ?? this.languageCode,
      preferredCategories: preferredCategories ?? this.preferredCategories,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
    );
  }
}

class UserPreferences {
  const UserPreferences({
    this.localeLanguageCode,
    this.themeModeIndex = 0,
    this.showOnlyWheelchairAccessible = false,
  });

  final String? localeLanguageCode;
  final int themeModeIndex;
  final bool showOnlyWheelchairAccessible;

  Map<String, dynamic> toJson() => {
        'localeLanguageCode': localeLanguageCode,
        'themeModeIndex': themeModeIndex,
        'showOnlyWheelchairAccessible': showOnlyWheelchairAccessible,
      };

  factory UserPreferences.fromJson(Map<String, dynamic> json) => UserPreferences(
        localeLanguageCode: json['localeLanguageCode'] as String?,
        themeModeIndex: json['themeModeIndex'] as int? ?? 0,
        showOnlyWheelchairAccessible:
            json['showOnlyWheelchairAccessible'] as bool? ?? false,
      );
}

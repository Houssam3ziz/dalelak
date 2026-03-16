/// Extended profile data stored locally (firstName, lastName, phone, address, email).
/// [lastProfileUpdateAt] is used to enforce the 30-day edit limit.
class UserProfileData {
  const UserProfileData({
    this.firstName,
    this.lastName,
    this.phone,
    this.address,
    this.email,
    this.lastProfileUpdateAt,
  });

  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? address;
  final String? email;
  final DateTime? lastProfileUpdateAt;

  static const int _editCooldownDays = 0;

  /// Whether the user can edit profile (either never updated or 30+ days since last update).
  bool get canEdit {
    if (lastProfileUpdateAt == null) return true;
    final now = DateTime.now();
    return now.difference(lastProfileUpdateAt!).inDays >= _editCooldownDays;
  }

  /// Days remaining until next edit is allowed. 0 if [canEdit] is true.
  int get daysUntilNextEdit {
    if (lastProfileUpdateAt == null) return 0;
    final now = DateTime.now();
    final days =
        _editCooldownDays - now.difference(lastProfileUpdateAt!).inDays;
    return days > 0 ? days : 0;
  }

  UserProfileData copyWith({
    String? firstName,
    String? lastName,
    String? phone,
    String? address,
    String? email,
    DateTime? lastProfileUpdateAt,
  }) {
    return UserProfileData(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      email: email ?? this.email,
      lastProfileUpdateAt: lastProfileUpdateAt ?? this.lastProfileUpdateAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'address': address,
      'email': email,
      'lastProfileUpdateAt': lastProfileUpdateAt?.toIso8601String(),
    };
  }

  factory UserProfileData.fromJson(Map<String, dynamic> json) {
    DateTime? lastProfileUpdateAt;
    final v = json['lastProfileUpdateAt'];
    if (v is String) {
      lastProfileUpdateAt = DateTime.tryParse(v);
    }
    return UserProfileData(
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
      email: json['email'] as String?,
      lastProfileUpdateAt: lastProfileUpdateAt,
    );
  }
}

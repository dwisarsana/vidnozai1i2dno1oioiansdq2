class UserProfile {
  final String name;
  final bool isProDemo;
  final bool onboardingDone;

  UserProfile({
    required this.name,
    this.isProDemo = false,
    this.onboardingDone = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'isProDemo': isProDemo,
      'onboardingDone': onboardingDone,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] ?? '',
      isProDemo: json['isProDemo'] ?? false,
      onboardingDone: json['onboardingDone'] ?? false,
    );
  }

  UserProfile copyWith({
    String? name,
    bool? isProDemo,
    bool? onboardingDone,
  }) {
    return UserProfile(
      name: name ?? this.name,
      isProDemo: isProDemo ?? this.isProDemo,
      onboardingDone: onboardingDone ?? this.onboardingDone,
    );
  }
}

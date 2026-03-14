import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String name;
  final List<String> allergies;

  const UserProfile({
    this.name = '',
    this.allergies = const [],
  });

  UserProfile copyWith({
    String? name,
    List<String>? allergies,
  }) {
    return UserProfile(
      name: name ?? this.name,
      allergies: allergies ?? this.allergies,
    );
  }

  bool hasAllergyTo(String substance) {
    return allergies.any(
      (a) => a.toLowerCase().contains(substance.toLowerCase()) ||
             substance.toLowerCase().contains(a.toLowerCase()),
    );
  }

  @override
  List<Object?> get props => [name, allergies];
}

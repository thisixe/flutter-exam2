import '../entities/user_profile.dart';

class CheckAllergy {
  /// Check if a medication (by its known substances) conflicts with user allergies.
  /// Returns a list of matching allergy reasons.
  List<String> call({
    required List<String> medicationSubstances,
    required UserProfile userProfile,
  }) {
    final matches = <String>[];

    for (final substance in medicationSubstances) {
      for (final allergy in userProfile.allergies) {
        if (_isMatch(substance, allergy)) {
          matches.add(
            'You are allergic to $allergy, and this medication contains $substance',
          );
        }
      }
    }

    return matches;
  }

  bool _isMatch(String substance, String allergy) {
    final s = substance.toLowerCase().trim();
    final a = allergy.toLowerCase().trim();

    // Direct match
    if (s == a) return true;

    // Partial match (one contains the other)
    if (s.contains(a) || a.contains(s)) return true;

    // Known drug family relationships
    final drugFamilies = <String, List<String>>{
      'penicillin': ['amoxicillin', 'ampicillin', 'penicillin', 'piperacillin'],
      'sulfonamide': ['sulfamethoxazole', 'sulfasalazine', 'sulfonamide'],
      'nsaid': ['aspirin', 'ibuprofen', 'naproxen', 'diclofenac'],
      'cephalosporin': ['cephalexin', 'cefazolin', 'ceftriaxone'],
    };

    for (final entry in drugFamilies.entries) {
      final family = entry.value;
      final familyName = entry.key;

      final substanceInFamily = family.any((f) => s.contains(f) || f.contains(s));
      final allergyIsFamily = a.contains(familyName) || family.any((f) => a.contains(f) || f.contains(a));

      if (substanceInFamily && allergyIsFamily) return true;
    }

    return false;
  }
}

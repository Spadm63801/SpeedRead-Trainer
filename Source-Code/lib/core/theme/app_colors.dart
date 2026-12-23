import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  // Primary brand palette — calm, focused indigo-teal editorial look
  static const Color seed = Color(0xFF0F766E);
  static const Color tealPrimary = Color(0xFF0F766E);
  static const Color tealBright = Color(0xFF14B8A6);
  static const Color amberAccent = Color(0xFFD97706);
  static const Color coralPivot = Color(0xFFE11D48);
  static const Color indigoSecondary = Color(0xFF4F46E5);
  static const Color skyInfo = Color(0xFF0284C7);
  static const Color emeraldSuccess = Color(0xFF059669);

  // Light surfaces
  static const Color lightBackground = Color(0xFFF6F8F7);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFEDF2F0);
  static const Color lightBorder = Color(0xFFDCE4E1);

  // Dark surfaces
  static const Color darkBackground = Color(0xFF0E1413);
  static const Color darkSurface = Color(0xFF161F1D);
  static const Color darkSurfaceMuted = Color(0xFF1F2B28);
  static const Color darkBorder = Color(0xFF2B3A36);

  // Difficulty colors
  static Color difficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
      case 'beginner':
        return emeraldSuccess;
      case 'medium':
      case 'intermediate':
        return amberAccent;
      case 'hard':
      case 'advanced':
        return coralPivot;
      default:
        return tealPrimary;
    }
  }

  // Skill tag colors
  static Color skillColor(String skill) {
    switch (skill.toLowerCase()) {
      case 'memory':
        return indigoSecondary;
      case 'vocabulary':
        return skyInfo;
      case 'density':
        return amberAccent;
      default:
        return tealPrimary;
    }
  }
}

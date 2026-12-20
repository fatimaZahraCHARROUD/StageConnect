class Validators {
  Validators._();
  
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? Function(String?) required([
    String message = 'Ce champ est obligatoire',
  ]) {
    return (value) => (value == null || value.trim().isEmpty) ? message : null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "L'e-mail est obligatoire";
    }
    if (!_emailRegex.hasMatch(value.trim())) return 'E-mail invalide';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Mot de passe obligatoire';
    if (value.length < 6) return 'Au moins 6 caractères';
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Téléphone obligatoire';
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10) return 'Numéro de téléphone invalide';
    return null;
  }

  
}

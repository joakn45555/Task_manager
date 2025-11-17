class AppConstants {
  static const String appName = 'Task Manager';
  static const String appVersion = '1.0.0';
  
  // Firestore collections
  static const String tasksCollection = 'tasks';
  static const String usersCollection = 'users';
  
  // Storage paths
  static const String userProfilePictures = 'profile_pictures';
  
  // API endpoints
  static const String baseApiUrl = 'https://jsonplaceholder.typicode.com';
  
  // SharedPreferences keys
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
}

class ValidationMessages {
  static const String emailRequired = 'El correo electrónico es requerido';
  static const String emailInvalid = 'Ingresa un correo electrónico válido';
  static const String passwordRequired = 'La contraseña es requerida';
  static const String passwordMinLength = 'La contraseña debe tener al menos 6 caracteres';
  static const String nameRequired = 'El nombre es requerido';
  static const String nameMinLength = 'El nombre debe tener al menos 2 caracteres';
  static const String confirmPasswordRequired = 'Confirma tu contraseña';
  static const String passwordsNotMatch = 'Las contraseñas no coinciden';
}
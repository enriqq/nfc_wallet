import 'package:flutter/material.dart';

class UserState extends ChangeNotifier {
  String _username = 'LaylaSunshine19';
  String _email = 'layla.cevedo@email.com';
  String _name = 'Layla Cevedo';
  String _password = '••••••••••••';
  String _profileImage =
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400';

  // Getters
  String get username => _username;
  String get email => _email;
  String get name => _name;
  String get password => _password;
  String get profileImage => _profileImage;

  // Métodos para actualizar datos
  void updateProfile({
    String? username,
    String? email,
    String? name,
    String? password,
    String? profileImage,
  }) {
    if (username != null) _username = username;
    if (email != null) _email = email;
    if (name != null) _name = name;
    if (password != null) _password = password;
    if (profileImage != null) _profileImage = profileImage;
    notifyListeners();
  }

  bool validateCurrentPassword(String currentPassword) {
    // En una aplicación real, aquí se haría la validación contra el backend
    return currentPassword == _password;
  }

  bool updatePassword(String currentPassword, String newPassword) {
    if (validateCurrentPassword(currentPassword)) {
      _password = newPassword;
      notifyListeners();
      return true;
    }
    return false;
  }
}

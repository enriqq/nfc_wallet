import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../state/app_state.dart';
import '../state/user_state.dart';
import '../ui/localizations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _showLanguageSelector() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Seleccionar Idioma',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('English'),
                onTap: () {
                  context.read<AppState>().setLocale('en');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Español'),
                onTap: () {
                  context.read<AppState>().setLocale('es');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showHelpAndSupport() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ayuda y Soporte',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.email),
                title: const Text('Contactar Soporte'),
                subtitle: const Text('soporte@walen.app'),
                onTap: () {
                  // Implementar envío de correo
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.help),
                title: const Text('FAQ'),
                subtitle: const Text('Preguntas frecuentes'),
                onTap: () {
                  // Implementar navegación a FAQ
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    // Profile Picture
                    Consumer<UserState>(
                      builder: (context, userState, _) => Stack(
                        children: [
                          CircleAvatar(
                            radius: 60,
                            backgroundImage:
                                userState.profileImage.startsWith('http')
                                    ? NetworkImage(userState.profileImage)
                                        as ImageProvider
                                    : FileImage(File(userState.profileImage)),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () =>
                                  Navigator.pushNamed(context, '/edit-profile'),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF5B4E9D),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.edit,
                                  size: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Name
                    Consumer<UserState>(
                      builder: (context, userState, _) {
                        final nameParts = userState.name.split(' ');
                        return Column(
                          children: [
                            Text(
                              nameParts[0], // Primer nombre
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              nameParts.length > 1
                                  ? nameParts[1]
                                  : '', // Apellido
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF5B4E9D),
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 8),
                    Consumer<UserState>(
                      builder: (context, userState, _) => Text(
                        userState.email,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Profile Section
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Profile',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    _buildMenuItem(
                      context,
                      icon: Icons.person,
                      iconColor: Colors.pink,
                      backgroundColor: Colors.pink.shade50,
                      title: 'Manage User',
                      onTap: () {
                        Navigator.pushNamed(context, '/edit-profile');
                      },
                    ),

                    const SizedBox(height: 8),

                    _buildMenuItem(
                      context,
                      icon: Icons.credit_card,
                      iconColor: Colors.blue,
                      backgroundColor: Colors.blue.shade50,
                      title: 'My Cards',
                      onTap: () {},
                    ),

                    const SizedBox(height: 24),

                    // Settings Section
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Settings',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    _buildMenuItem(
                      context,
                      icon: Icons.notifications,
                      iconColor: Colors.green,
                      backgroundColor: Colors.green.shade50,
                      title: 'Notification',
                      onTap: () {},
                    ),

                    const SizedBox(height: 8),

                    _buildMenuItemWithSwitch(
                      context,
                      icon: Icons.dark_mode,
                      iconColor: Colors.blue,
                      backgroundColor: Colors.blue.shade50,
                      title: AppLocalizations.of(context).darkMode,
                      value: appState.isDarkMode,
                      onChanged: (value) {
                        appState.toggleTheme();
                      },
                    ),

                    const SizedBox(height: 8),

                    _buildMenuItem(
                      context,
                      icon: Icons.help_outline,
                      iconColor: Colors.orange,
                      backgroundColor: Colors.orange.shade50,
                      title: AppLocalizations.of(context).helpSupport,
                      onTap: _showHelpAndSupport,
                    ),

                    const SizedBox(height: 8),

                    _buildMenuItem(
                      context,
                      icon: Icons.language,
                      iconColor: Colors.green,
                      backgroundColor: Colors.green.shade50,
                      title: AppLocalizations.of(context).language,
                      onTap: _showLanguageSelector,
                    ),

                    const SizedBox(height: 40),

                    // Sign Out Button
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _showLogoutDialog(context);
                          },
                          icon: const Icon(Icons.logout,
                              color: Color(0xFF5B4E9D)),
                          label: const Text(
                            'Sign out',
                            style: TextStyle(
                              color: Color(0xFF5B4E9D),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple.shade50,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 80), // Extra space for bottom navigation
                  ],
                ),
              ),
            ),

            // Bottom Navigation Bar
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(
                color: Color(0xFF5B4E9D),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.home, color: Colors.white),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/home');
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.history, color: Colors.white),
                    onPressed: () {
                      Navigator.pushNamed(context, '/history');
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.person, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: backgroundColor,
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItemWithSwitch(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: backgroundColor,
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: const Color(0xFF5B4E9D),
              activeTrackColor: const Color(0xFF5B4E9D).withAlpha(128),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Cerrar sesión'),
          content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              },
              child: const Text(
                'Cerrar sesión',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}

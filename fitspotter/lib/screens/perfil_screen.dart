import 'package:flutter/material.dart';
import 'package:fitspotter/theme/theme.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<CustomColors>()!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: customColors.celeste!,
        elevation: 0,
        title: const Text(
          'Perfil',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/perfil.jpg'),
                ),
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: customColors.celpotente!,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Isidora Pérez',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'isidora.perez@example.com',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            _buildProfileOption(
              icon: Icons.person_outline,
              label: 'Editar Perfil',
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.favorite,
              label: 'Mis Favoritos',
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.history,
              label: 'Historial de Reservas',
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.language,
              label: 'Idioma',
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.settings,
              label: 'Ajustes',
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.help,
              label: 'Ayuda y Soporte',
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.description,
              label: 'Términos y Condiciones',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.black),
        title: Text(label),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import 'personal_info_screen.dart';
import 'saved_address_screen.dart';
import 'change_password_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text('Profile', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1E2E52))),
              const SizedBox(height: 30),
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF81CCF9),
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 15),
              Text(userProvider.fullName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E2E52))),
              const Text('Member Since 2023', style: TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 40),
              _buildSectionTitle('Pengaturan Akun'),
              _buildProfileItem(context, Icons.person_outline, 'Informasi Pribadi', const PersonalInfoScreen()),
              _buildProfileItem(context, Icons.map_outlined, 'Alamat Tersimpan', const SavedAddressScreen()),
              _buildProfileItem(context, Icons.notifications_none, 'Pengaturan Notifikasi', null),
              const SizedBox(height: 30),
              _buildSectionTitle('Keamanan'),
              _buildProfileItem(context, Icons.lock_outline, 'Ubah Kata Sandi', const ChangePasswordScreen()),
              const SizedBox(height: 30),
              _buildSectionTitle('Lainnya'),
              _buildProfileItem(context, Icons.help_outline, 'Pusat Bantuan', null),
              _buildProfileItem(context, Icons.description_outlined, 'Ketentuan Layanan', null),
              _buildProfileItem(context, Icons.privacy_tip, 'Kebijakan Privasi', null),
              const SizedBox(height: 40),
              TextButton(
                onPressed: () {},
                child: const Text('Logout', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 15),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 14)),
      ),
    );
  }

  Widget _buildProfileItem(BuildContext context, IconData icon, String label, Widget? targetScreen) {
    return GestureDetector(
      onTap: () {
        if (targetScreen != null) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => targetScreen));
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF1E2E52)),
            const SizedBox(width: 15),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF1E2E52))),
            const Spacer(),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

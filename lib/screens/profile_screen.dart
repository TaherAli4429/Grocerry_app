import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.borderGrey),
            ),
            child: IconButton(
              icon: const Icon(Icons.more_vert, size: 20),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
            ),
            const SizedBox(height: 16),
            Text('Alex', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 4),
            Text(
              'alex@domain.com',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textGrey),
            ),
            const SizedBox(height: 32),
            _buildProfileOption(Icons.person_outline, 'Edit profile', () {}),
            _buildProfileOption(Icons.location_on_outlined, 'Location', () {}),
            _buildProfileOption(Icons.history, 'History', () {}),
            _buildProfileOption(Icons.favorite_border, 'Favorites', () {}),
            _buildProfileOption(Icons.lock_outline, 'Change password', () {}),
            _buildProfileOption(Icons.info_outline, 'About', () {}),
            _buildProfileOption(Icons.logout, 'Logout', () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            }, isDestructive: true),
            const SizedBox(
              height: 32,
            ), // Add space at bottom to account for navigation bar
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color:
                    isDestructive
                        ? AppColors.error.withOpacity(0.1)
                        : AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color:
                      isDestructive ? Colors.transparent : AppColors.borderGrey,
                ),
              ),
              child: Icon(
                icon,
                color: isDestructive ? AppColors.error : AppColors.textDark,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: isDestructive ? AppColors.error : AppColors.textDark,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isDestructive ? AppColors.error : AppColors.textGrey,
            ),
          ],
        ),
      ),
    );
  }
}

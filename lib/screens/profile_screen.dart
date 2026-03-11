import 'package:flutter/material.dart';
import '../core/app_constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double hPadding = AppLayout.horizontalPadding(context);
    final double vPadding = AppLayout.verticalSectionPadding(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: vPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: hPadding),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(
                        'https://picsum.photos/seed/user77/200',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Syed Zain ul Abidin Ali',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize:
                                  AppLayout.headingFontSize(context) * 0.5,
                            ),
                          ),
                          const Text(
                            '@syedali • View Channel >',
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Action Buttons
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: hPadding),
                child: Row(
                  children: [
                    _buildActionChip(
                      Icons.switch_account_outlined,
                      'Switch account',
                    ),
                    const SizedBox(width: 8),
                    _buildActionChip(Icons.verified_user, 'Google Account'),
                    const SizedBox(width: 8),
                    _buildActionChip(Icons.visibility_outlined, 'Incognito'),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // History Section
              _buildSectionHeader('History', hPadding, 'View all'),
              const SizedBox(height: 16),
              SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: hPadding),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return _buildHistoryItem(index);
                  },
                ),
              ),
              const SizedBox(height: 32),

              // Playlists Section
              _buildSectionHeader('Playlists', hPadding, 'View all'),
              const SizedBox(height: 16),
              SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: hPadding),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return _buildHistoryItem(index + 10, isPlaylist: true);
                  },
                ),
              ),

              // Settings Menu
              const SizedBox(height: 24),
              _buildMenuTile(Icons.settings_outlined, 'Settings'),
              _buildMenuTile(Icons.help_outline, 'Help & feedback'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, double padding, String action) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              action,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(int index, {bool isPlaylist = false}) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(
                  'https://picsum.photos/seed/profile$index/300/200',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isPlaylist ? 'Favorite Marvel Clips' : 'Avengers: Doomsday Clip',
            maxLines: 2,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.grey,
        size: 14,
      ),
    );
  }
}

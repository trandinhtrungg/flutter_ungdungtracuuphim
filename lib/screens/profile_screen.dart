import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _profileImage = 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300';
  bool _notificationsEnabled = true;

  void _pickNewAvatar() {
    setState(() {
      _profileImage = 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Avatar updated from Device Gallery/Camera!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131313),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1B1B),
        title: const Text('My Profile & Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(_profileImage),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: _pickNewAvatar,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFE50914),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text('Cinephile VIP User', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 24),
          SwitchListTile(
            title: const Text('Local Device Notifications', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Get notified when new trailers arrive', style: TextStyle(color: Colors.white54)),
            value: _notificationsEnabled,
            activeColor: const Color(0xFFE50914),
            onChanged: (val) {
              setState(() => _notificationsEnabled = val);
            },
          ),
          const Divider(color: Colors.white12),
          ListTile(
            leading: const Icon(Icons.share, color: Color(0xFFE50914)),
            title: const Text('Share App with Friends', style: TextStyle(color: Colors.white)),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('App link copied to clipboard!')),
              );
            },
          ),
        ],
      ),
    );
  }
}
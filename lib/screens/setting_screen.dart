import 'package:flutter/material.dart';

class SettingScreen extends StatefulWidget {
  final VoidCallback? onClearAllData;

  const SettingScreen({super.key, this.onClearAllData});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        backgroundColor: isDarkMode
            ? Colors.grey.shade900
            : Colors.lightGreen.shade50,
        foregroundColor: isDarkMode ? Colors.white : Colors.black,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: isDarkMode
          ? Colors.grey.shade900
          : Colors.lightGreen.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Appearance Section
                _buildSectionHeader('Appearance'),
                SizedBox(height: 10),
                _buildSettingCard(
                  children: [
                    _buildSwitchTile(
                      icon: Icons.dark_mode,
                      title: 'Dark Mode',
                      subtitle: 'Enable dark theme',
                      value: isDarkMode,
                      onChanged: (value) {
                        setState(() {
                          isDarkMode = value;
                        });
                      },
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // About Section
                _buildSectionHeader('About'),
                SizedBox(height: 10),
                _buildSettingCard(
                  children: [
                    _buildListTile(
                      icon: Icons.info,
                      title: 'App Version',
                      subtitle: '1.0.0',
                      onTap: () {},
                    ),
                    Divider(height: 1),
                    _buildListTile(
                      icon: Icons.help,
                      title: 'Help & Support',
                      subtitle: 'Get help',
                      onTap: () => _showHelpDialog(),
                    ),
                    Divider(height: 1),
                    _buildListTile(
                      icon: Icons.feedback,
                      title: 'Send Feedback',
                      subtitle: 'Share your thoughts',
                      onTap: () => _showFeedbackDialog(),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Danger Zone
                _buildSectionHeader('Danger Zone'),
                SizedBox(height: 10),
                _buildSettingCard(
                  children: [
                    _buildListTile(
                      icon: Icons.delete_forever,
                      title: 'Clear All Data',
                      subtitle: 'Delete all tasks permanently',
                      onTap: () => _showClearDataDialog(),
                      isDestructive: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: isDarkMode ? Colors.white70 : Colors.grey.shade700,
      ),
    );
  }

  Widget _buildSettingCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey.shade800 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(
        title,
        style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: isDarkMode ? Colors.white60 : Colors.grey.shade600,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.green,
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: isDestructive ? Colors.red : Colors.green),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive
              ? Colors.red
              : (isDarkMode ? Colors.white : Colors.black),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: isDarkMode ? Colors.white60 : Colors.grey.shade600,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: isDarkMode ? Colors.white54 : Colors.grey,
      ),
      onTap: onTap,
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDarkMode ? Colors.grey.shade800 : Colors.white,
          title: Text(
            'Help & Support',
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How to use this app:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '• Tap the + button to add new tasks',
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black,
                ),
              ),
              Text(
                '• Tap checkboxes to mark tasks complete',
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black,
                ),
              ),
              Text(
                '• Use filters to view different task states',
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black,
                ),
              ),
              Text(
                '• Check your progress in the dashboard',
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Got it'),
            ),
          ],
        );
      },
    );
  }

  void _showFeedbackDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDarkMode ? Colors.grey.shade800 : Colors.white,
          title: Text(
            'Send Feedback',
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
          ),
          content: Text(
            'We\'d love to hear from you! Please share your feedback to help us improve the app.',
            style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Feedback sent! Thank you.')),
                );
              },
              child: Text('Send'),
            ),
          ],
        );
      },
    );
  }

  void _showClearDataDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDarkMode ? Colors.grey.shade800 : Colors.white,
          title: Text(
            'Clear All Data',
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
          ),
          content: Text(
            'This will permanently delete all your tasks. This action cannot be undone.',
            style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Actually clear all tasks
                widget.onClearAllData?.call();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('All tasks cleared successfully!')),
                );
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: Text('Clear'),
            ),
          ],
        );
      },
    );
  }
}

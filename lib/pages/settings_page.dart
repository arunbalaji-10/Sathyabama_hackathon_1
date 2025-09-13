import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _criticalAlertsEnabled = true;
  bool _soundAlertsEnabled = true;
  bool _emailNotifications = false;
  bool _smsNotifications = true;
  bool _darkModeEnabled = false;
  bool _autoBackupEnabled = true;
  String _selectedLanguage = 'English';
  String _alertFrequency = 'Immediate';
  String _dataRetention = '1 Year';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF8FAFC),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // System Configuration Section
            _buildSettingsSection(
              'System Configuration',
              Icons.settings,
              Color(0xFF6C5CE7),
              [
                _buildSwitchTile(
                  'Dark Mode',
                  'Enable dark theme for better visibility',
                  Icons.dark_mode,
                  _darkModeEnabled,
                  (value) => setState(() => _darkModeEnabled = value),
                ),
                _buildDropdownTile(
                  'Language',
                  'Select system language',
                  Icons.language,
                  _selectedLanguage,
                  ['English', 'Spanish', 'French', 'German', 'Chinese'],
                  (value) => setState(() => _selectedLanguage = value!),
                ),
                _buildDropdownTile(
                  'Data Retention',
                  'How long to keep patient data',
                  Icons.storage,
                  _dataRetention,
                  ['6 Months', '1 Year', '2 Years', '5 Years', 'Indefinite'],
                  (value) => setState(() => _dataRetention = value!),
                ),
              ],
            ),
            SizedBox(height: 32),

            // Notifications & Alerts Section
            _buildSettingsSection(
              'Notifications & Alerts',
              Icons.notifications,
              Color(0xFFFF6B6B),
              [
                _buildSwitchTile(
                  'Push Notifications',
                  'Receive notifications on this device',
                  Icons.notifications_active,
                  _notificationsEnabled,
                  (value) => setState(() => _notificationsEnabled = value),
                ),
                _buildSwitchTile(
                  'Critical Alerts',
                  'Immediate alerts for critical patient conditions',
                  Icons.warning,
                  _criticalAlertsEnabled,
                  (value) => setState(() => _criticalAlertsEnabled = value),
                ),
                _buildSwitchTile(
                  'Sound Alerts',
                  'Play sound for important notifications',
                  Icons.volume_up,
                  _soundAlertsEnabled,
                  (value) => setState(() => _soundAlertsEnabled = value),
                ),
                _buildSwitchTile(
                  'Email Notifications',
                  'Send notifications to registered email',
                  Icons.email,
                  _emailNotifications,
                  (value) => setState(() => _emailNotifications = value),
                ),
                _buildSwitchTile(
                  'SMS Notifications',
                  'Send critical alerts via SMS',
                  Icons.sms,
                  _smsNotifications,
                  (value) => setState(() => _smsNotifications = value),
                ),
                _buildDropdownTile(
                  'Alert Frequency',
                  'How often to send non-critical alerts',
                  Icons.schedule,
                  _alertFrequency,
                  ['Immediate', 'Every 5 minutes', 'Every 15 minutes', 'Hourly'],
                  (value) => setState(() => _alertFrequency = value!),
                ),
              ],
            ),
            SizedBox(height: 32),

            // Data Management Section
            _buildSettingsSection(
              'Data Management',
              Icons.folder,
              Color(0xFF4ECDC4),
              [
                _buildSwitchTile(
                  'Auto Backup',
                  'Automatically backup patient data',
                  Icons.backup,
                  _autoBackupEnabled,
                  (value) => setState(() => _autoBackupEnabled = value),
                ),
                _buildActionTile(
                  'Export Patient Data',
                  'Download patient records as CSV/PDF',
                  Icons.file_download,
                  () => _showExportDialog(),
                ),
                _buildActionTile(
                  'Import Data',
                  'Import patient data from external sources',
                  Icons.file_upload,
                  () => _showImportDialog(),
                ),
                _buildActionTile(
                  'Clear Cache',
                  'Clear temporary files and cached data',
                  Icons.clear_all,
                  () => _showClearCacheDialog(),
                ),
              ],
            ),
            SizedBox(height: 32),

            // Security & Privacy Section
            _buildSettingsSection(
              'Security & Privacy',
              Icons.security,
              Color(0xFF45B7D1),
              [
                _buildActionTile(
                  'Change Password',
                  'Update your account password',
                  Icons.lock,
                  () => _showPasswordDialog(),
                ),
                _buildActionTile(
                  'Two-Factor Authentication',
                  'Enable 2FA for enhanced security',
                  Icons.verified_user,
                  () => _show2FADialog(),
                ),
                _buildActionTile(
                  'Privacy Settings',
                  'Manage data sharing and privacy options',
                  Icons.privacy_tip,
                  () => _showPrivacyDialog(),
                ),
                _buildActionTile(
                  'Audit Log',
                  'View system access and activity logs',
                  Icons.history,
                  () => _showAuditLogDialog(),
                ),
              ],
            ),
            SizedBox(height: 32),

            // System Tools Section
            _buildSettingsSection(
              'System Tools',
              Icons.build,
              Color(0xFF9B59B6),
              [
                _buildActionTile(
                  'System Diagnostics',
                  'Run system health check and diagnostics',
                  Icons.health_and_safety,
                  () => _runDiagnostics(),
                ),
                _buildActionTile(
                  'Database Maintenance',
                  'Optimize and maintain database performance',
                  Icons.storage,
                  () => _showMaintenanceDialog(),
                ),
                _buildActionTile(
                  'Update System',
                  'Check for and install system updates',
                  Icons.system_update,
                  () => _checkForUpdates(),
                ),
                _buildActionTile(
                  'Generate Reports',
                  'Create system and patient reports',
                  Icons.assessment,
                  () => _showReportsDialog(),
                ),
              ],
            ),
            SizedBox(height: 32),

            // About & Support Section
            _buildSettingsSection(
              'About & Support',
              Icons.info,
              Color(0xFFFFB347),
              [
                _buildInfoTile('Version', '1.0.0', Icons.info_outline),
                _buildInfoTile('Last Updated', 'December 13, 2024', Icons.update),
                _buildActionTile(
                  'Contact Support',
                  'Get help and technical support',
                  Icons.support_agent,
                  () => _contactSupport(),
                ),
                _buildActionTile(
                  'Documentation',
                  'View user manual and documentation',
                  Icons.menu_book,
                  () => _openDocumentation(),
                ),
                _buildActionTile(
                  'License Information',
                  'View software licenses and terms',
                  Icons.gavel,
                  () => _showLicenseDialog(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(String title, IconData icon, Color color, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, IconData icon, bool value, Function(bool) onChanged) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: Colors.grey[600]),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D3748),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Color(0xFF6C5CE7),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownTile(String title, String subtitle, IconData icon, String value, List<String> options, Function(String?) onChanged) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: Colors.grey[600]),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D3748),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                items: options.map((String option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[200]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 20, color: Colors.grey[600]),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2D3748),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile(String title, String value, IconData icon) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: Colors.grey[600]),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D3748),
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Dialog and action methods
  void _showExportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Export Patient Data'),
        content: Text('Select the format and date range for exporting patient data.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Export')),
        ],
      ),
    );
  }

  void _showImportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Import Data'),
        content: Text('Select the file to import patient data from.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Import')),
        ],
      ),
    );
  }

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear Cache'),
        content: Text('This will clear all temporary files and cached data. Continue?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Clear'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          ),
        ],
      ),
    );
  }

  void _showPasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Change Password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'Current Password'), obscureText: true),
            SizedBox(height: 16),
            TextField(decoration: InputDecoration(labelText: 'New Password'), obscureText: true),
            SizedBox(height: 16),
            TextField(decoration: InputDecoration(labelText: 'Confirm Password'), obscureText: true),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Update')),
        ],
      ),
    );
  }

  void _show2FADialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Two-Factor Authentication'),
        content: Text('Enable 2FA to add an extra layer of security to your account.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Enable')),
        ],
      ),
    );
  }

  void _showPrivacyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Privacy Settings'),
        content: Text('Manage your privacy preferences and data sharing options.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Close')),
        ],
      ),
    );
  }

  void _showAuditLogDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Audit Log'),
        content: Container(
          width: double.maxFinite,
          height: 300,
          child: ListView(
            children: [
              ListTile(title: Text('User login'), subtitle: Text('Dec 13, 2024 - 10:30 AM')),
              ListTile(title: Text('Patient data accessed'), subtitle: Text('Dec 13, 2024 - 10:25 AM')),
              ListTile(title: Text('Settings modified'), subtitle: Text('Dec 13, 2024 - 10:20 AM')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Close')),
        ],
      ),
    );
  }

  void _runDiagnostics() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('System Diagnostics'),
        content: Text('Running system health check...'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Close')),
        ],
      ),
    );
  }

  void _showMaintenanceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Database Maintenance'),
        content: Text('This will optimize database performance. Continue?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Optimize')),
        ],
      ),
    );
  }

  void _checkForUpdates() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('System Updates'),
        content: Text('Checking for available updates...'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Close')),
        ],
      ),
    );
  }

  void _showReportsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Generate Reports'),
        content: Text('Select the type of report to generate.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Generate')),
        ],
      ),
    );
  }

  void _contactSupport() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Contact Support'),
        content: Text('Email: support@healthmonitor.com\nPhone: +1 (555) 123-4567'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Close')),
        ],
      ),
    );
  }

  void _openDocumentation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Documentation'),
        content: Text('Opening user manual and documentation...'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Close')),
        ],
      ),
    );
  }

  void _showLicenseDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('License Information'),
        content: Text('Health Monitor System v1.0.0\n\nLicensed under MIT License\n\nCopyright (c) 2024 Health Monitor Inc.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Close')),
        ],
      ),
    );
  }
}

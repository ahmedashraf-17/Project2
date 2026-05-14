import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({super.key});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  bool _isDark = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDark = prefs.getBool('isDark') ?? false;
    });
  }

  Future<void> _saveTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDark', isDark);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تخصيص المظهر'),
        elevation: 0,
      ),
      body: ListView(
        children: [
          SwitchListTile(
            value: _isDark,
            onChanged: (value) {
              setState(() {
                _isDark = value;
              });
              _saveTheme(value);
            },
            title: const Text('الوضع الليلي'),
            subtitle: const Text('تغيير لون التطبيق إلى الوضع الداكن'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.color_lens),
            title: const Text('اللون الأساسي'),
            subtitle: const Text('تغيير لون التطبيق الرئيسي'),
            onTap: () {
              // لون مميز
            },
          ),
        ],
      ),
    );
  }
}
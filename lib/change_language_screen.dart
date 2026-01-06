import 'package:flutter/material.dart';

import 'main.dart';

class ChangeLanguageScreen extends StatefulWidget {
  const ChangeLanguageScreen({super.key});

  @override
  State<ChangeLanguageScreen> createState() => _ChangeLanguageScreenState();
}

class _ChangeLanguageScreenState extends State<ChangeLanguageScreen> {
  String selectedLanguage = 'en';

  @override
  void initState() {
    selectedLanguage = localization.currentLocale?.languageCode ?? 'en';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Change Language')),
      body: Column(
        children: [
          _languageItem(title: 'English', value: 'en'),
          _languageItem(title: 'ភាសាខ្មែរ', value: 'km'),
        ],
      ),
    );
  }

  Widget _languageItem({required String title, required String value}) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: selectedLanguage == value
          ? const Icon(Icons.check, color: Colors.green)
          : null,
      onTap: () {
        setState(() {
          selectedLanguage = value;
          localization.translate(selectedLanguage);
        });
      },
    );
  }
}

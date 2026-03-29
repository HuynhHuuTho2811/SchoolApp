import 'package:flutter/material.dart';

class LanguageAndCurrencyScreen extends StatefulWidget {
  static const name = '/startup';

  const LanguageAndCurrencyScreen({super.key});

  @override
  _LanguageAndCurrencyScreenState createState() =>
      _LanguageAndCurrencyScreenState();
}

class _LanguageAndCurrencyScreenState extends State<LanguageAndCurrencyScreen> {
  String? selectedLanguage; // Biến lưu ngôn ngữ đã chọn
  String? selectedCurrency; // Biến lưu loại tiền tệ đã chọn

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Language And Currency'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Row(
              children: const [
                Icon(Icons.language, color: Colors.teal, size: 24),
                // Icon trước dòng chữ
                SizedBox(width: 10),
                // Khoảng cách giữa icon và chữ
                Text(
                  'Choose Language',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 20, // Khoảng cách ngang giữa các nút
              runSpacing: 20, // Khoảng cách dọc giữa các hàng
              children: [
                _buildSelectableButton(
                  label: 'English',
                  isSelected: selectedLanguage == 'English',
                  onTap: () =>
                      setState(() {
                        selectedLanguage = 'English';
                      }),
                ),
                _buildSelectableButton(
                  label: 'Việt Nam',
                  isSelected: selectedLanguage == 'Việt Nam',
                  onTap: () =>
                      setState(() {
                        selectedLanguage = 'Việt Nam';
                      }),
                ),
                _buildSelectableButton(
                  label: '日本語',
                  isSelected: selectedLanguage == '日本語',
                  onTap: () =>
                      setState(() {
                        selectedLanguage = '日本語';
                      }),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: const [
                Icon(Icons.monetization_on, color: Colors.teal, size: 24),
                // Icon trước dòng chữ
                SizedBox(width: 10),
                // Khoảng cách giữa icon và chữ
                Text(
                  'Choose Currency',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 20, // Khoảng cách ngang giữa các nút
              runSpacing: 20, // Khoảng cách dọc giữa các hàng
              children: [
                _buildSelectableButton(
                  label: 'Dollar(\$)',
                  isSelected: selectedCurrency == 'Dollar(\$)',
                  onTap: () =>
                      setState(() {
                        selectedCurrency = 'Dollar(\$)';
                      }),
                ),
                _buildSelectableButton(
                  label: 'Việt Nam Đồng(₫)',
                  isSelected: selectedCurrency == 'Việt Nam Đồng(₫)',
                  onTap: () =>
                      setState(() {
                        selectedCurrency = 'Việt Nam Đồng(₫)';
                      }),
                ),
                _buildSelectableButton(
                  label: 'China Yuan(¥)',
                  isSelected: selectedCurrency == 'China Yuan(¥)',
                  onTap: () =>
                      setState(() {
                        selectedCurrency = 'China Yuan(¥)';
                      }),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedLanguage != null && selectedCurrency != null
                    ? () {
                  // Điều hướng đến màn hình tiếp theo
                  Navigator.of(context).pushReplacementNamed('/home');
                }
                    : null, // Disable button nếu chưa chọn đủ
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectableButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal : Colors.white,
          border: Border.all(color: Colors.teal),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.teal,
          ),
        ),
      ),
    );
  }
}

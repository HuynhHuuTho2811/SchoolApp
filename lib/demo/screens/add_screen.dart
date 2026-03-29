import 'package:flutter/material.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thêm mới'),
      ),
      body: Center(
        child: const Text('Trang thêm chi phí sẽ hiển thị ở đây'),
      ),
    );
  }
}

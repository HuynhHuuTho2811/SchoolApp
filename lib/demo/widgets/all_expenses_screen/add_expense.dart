import 'package:flutter/material.dart';

class AddExpensePage extends StatefulWidget {
  @override
  _AddExpensePageState createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  List<Map<String, dynamic>> categories = [
    {"icon": Icons.shopping_cart, "label": "Mua sắm"},
    {"icon": Icons.fastfood, "label": "Đồ ăn"},
    {"icon": Icons.phone, "label": "Điện thoại"},
    {"icon": Icons.sports, "label": "Giải trí"},
    {"icon": Icons.school, "label": "Giáo dục"},
    {"icon": Icons.brush, "label": "Sắc đẹp"},
    {"icon": Icons.group, "label": "Xã hội"},
    {"icon": Icons.directions_bus, "label": "Vận tải"},
    {"icon": Icons.checkroom, "label": "Quần áo"},
    {"icon": Icons.directions_car, "label": "Xe hơi"},
    {"icon": Icons.local_bar, "label": "Rượu"},
    {"icon": Icons.devices, "label": "Thiết bị điện tử"},
    {"icon": Icons.health_and_safety, "label": "Sức khỏe"},
    {"icon": Icons.pets, "label": "Thú cưng"},
    {"icon": Icons.home, "label": "Nhà ở"},
    {"icon": Icons.card_giftcard, "label": "Quà tặng"},
    {"icon": Icons.volunteer_activism, "label": "Quyên góp"},
    {"icon": Icons.child_friendly, "label": "Trẻ em"},
    {"icon": Icons.grass, "label": "Rau quả"},
  ];

  void _selectCategory(String label) {
    showDialog(
      context: context,
      builder: (context) {
        TextEditingController amountController = TextEditingController();
        return AlertDialog(
          title: Text("Nhập số tiền cho $label"),
          content: TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(hintText: "Nhập số tiền"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Hủy"),
            ),
            TextButton(
              onPressed: () {
                String amount = amountController.text;
                if (amount.isNotEmpty) {
                  // Thêm xử lý lưu dữ liệu ở đây
                  Navigator.pop(context);
                }
              },
              child: const Text("Lưu"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thêm"),
        backgroundColor: Colors.black87,
        actions: [
          IconButton(
            icon: const Icon(Icons.checklist),
            onPressed: () {},
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () => _selectCategory(category["label"]),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey[800],
                  child: Icon(
                    category["icon"],
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  category["label"],
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
      backgroundColor: Colors.black,
    );
  }
}

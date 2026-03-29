import 'package:flutter/material.dart';
import 'package:school_app/demo/screens/profile_screen.dart';

import '../constants/icons.dart';
import '../widgets/category_screen/total_chart.dart';
import '../widgets/expense_form.dart';
import 'all_expenses.dart';
import 'category_screen.dart';

class HomeScreen extends StatefulWidget {
  static const name = '/home';

  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    const AllExpenses(),
    const TotalChart(),
    const CategoryScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const ExpenseForm(),
          );
        },
        child: const Icon(Icons.add),
        backgroundColor: Colors.teal,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 4.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.account_balance_wallet),
              color: _currentIndex == 0 ? Colors.blue : Colors.grey,
              onPressed: () {
                setState(() {
                  _currentIndex = 0;
                });
              },
            ),
            // IconButton(
            //   icon: const Icon(Icons.pie_chart), // Khôi phục tab thứ 2
            //   color: _currentIndex == 1 ? Colors.green : Colors.grey,
            //   onPressed: () {
            //     setState(() {
            //       _currentIndex = 1;
            //     });
            //   },
            // ),
            const SizedBox(width: 35), // Khoảng cách cho nút FAB
            IconButton(
              icon: const Icon(Icons.view_list),
              color: _currentIndex == 2 ? Colors.orange : Colors.grey,
              onPressed: () {
                setState(() {
                  _currentIndex = 2;
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.person), // Khôi phục tab thứ 4
              color: _currentIndex == 3 ? Colors.purple : Colors.grey,
              onPressed: () {
                setState(() {
                  _currentIndex = 3;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
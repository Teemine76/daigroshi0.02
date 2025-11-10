import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text(
              '113 900 ₸',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: const [
                  _ExpenseItem(title: 'Покушать', amount: 20000),
                  _ExpenseItem(title: 'Заказ 1', amount: 15200),
                  _ExpenseItem(title: 'Кварт. Плата', amount: 35000),
                ],
              ),
            ),
            FloatingActionButton(
              onPressed: () {},
              backgroundColor: Colors.green.shade700,
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpenseItem extends StatelessWidget {
  final String title;
  final double amount;
  const _ExpenseItem({required this.title, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        title: Text(title),
        trailing: Text(
          '${amount.toStringAsFixed(0)} ₸',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

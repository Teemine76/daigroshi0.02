import 'package:flutter/material.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final goals = [
      {'title': 'Машина', 'progress': 0.7},
      {'title': 'Путешествие', 'progress': 0.5},
      {'title': 'Квартира', 'progress': 0.2},
      {'title': 'Сбережения', 'progress': 0.9},
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: goals.length,
                itemBuilder: (context, index) {
                  final g = goals[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      title: Text(g['title'] as String),
                      subtitle: LinearProgressIndicator(
                        value: g['progress'] as double,
                        backgroundColor: Colors.grey.shade300,
                        color: Colors.green.shade700,
                      ),
                      trailing: Icon(
                        (g['progress'] as double) >= 1.0
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

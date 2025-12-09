import 'package:flutter/material.dart';

class ArchiveScreen extends StatefulWidget {
  const ArchiveScreen({super.key});

  @override
  State<ArchiveScreen> createState() => _ArchiveScreenState();
}

class _ArchiveScreenState extends State<ArchiveScreen> {
  List<Map<String, dynamic>> archivedHabits = [
    {
      'id': '1',
      'name': 'Meditation',
      'icon': Icons.self_improvement,
      'status': 'Archived',
    },
    {
      'id': '2',
      'name': 'Fat Explanation',
      'icon': Icons.favorite,
      'status': 'Archived',
    },
    {
      'id': '3',
      'name': 'Meditation',
      'icon': Icons.self_improvement,
      'status': 'Archived',
    },
  ];

  String? _undoMessage;

  void _restoreHabit(int index) {
    final habit = archivedHabits[index];
    setState(() {
      archivedHabits.removeAt(index);
      _undoMessage = 'Habit moved to archive. [Undo]';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Expanded(
              child: Text('Habit moved to archive.'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  archivedHabits.insert(index, habit);
                  _undoMessage = null;
                });
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
              child: const Text(
                'Undo',
                style: TextStyle(color: Color(0xFF5B5FED)),
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF2C2C2E),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _clearAll() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C1C1E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Clear All',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Are you sure you want to clear all archived habits?',
            style: TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  archivedHabits.clear();
                });
                Navigator.pop(context);
              },
              child: const Text(
                'Clear',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Archived Habits',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: archivedHabits.isEmpty ? null : _clearAll,
            child: Text(
              'Clear All',
              style: TextStyle(
                color: archivedHabits.isEmpty ? Colors.grey : const Color(0xFF5B5FED),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      body: archivedHabits.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.archive_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No archived habits',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: archivedHabits.length,
              itemBuilder: (context, index) {
                return _buildArchivedHabitCard(index);
              },
            ),
    );
  }

  Widget _buildArchivedHabitCard(int index) {
    final habit = archivedHabits[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              habit['icon'],
              color: Colors.grey,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  habit['name'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  habit['status'],
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () => _restoreHabit(index),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF5B5FED)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            child: const Text(
              'Restore',
              style: TextStyle(
                color: Color(0xFF5B5FED),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

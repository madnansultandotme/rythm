import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../widgets/dashboard_habit_card.dart';

class DailyDashboardScreen extends StatefulWidget {
  const DailyDashboardScreen({super.key});

  @override
  State<DailyDashboardScreen> createState() => _DailyDashboardScreenState();
}

class _DailyDashboardScreenState extends State<DailyDashboardScreen> {
  int dayStreak = 12;
  
  List<Map<String, dynamic>> habits = [
    {
      'id': '1',
      'name': 'Read Book',
      'icon': Icons.menu_book,
      'color': const Color(0xFF4CAF50),
      'isCompleted': true,
      'progress': 1.0,
    },
    {
      'id': '2',
      'name': 'Running',
      'icon': Icons.directions_run,
      'color': const Color(0xFF5B5FED),
      'isCompleted': false,
      'progress': 0.5,
    },
    {
      'id': '3',
      'name': 'Read Book',
      'icon': Icons.menu_book,
      'color': const Color(0xFF5B5FED),
      'isCompleted': false,
      'progress': 0.0,
    },
  ];

  void _markComplete(int index) {
    setState(() {
      habits[index]['isCompleted'] = true;
      habits[index]['progress'] = 1.0;
      dayStreak++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Today',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFE5B4), Color(0xFFFFD700)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$dayStreak',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5B5FED),
                      ),
                    ),
                    const Text(
                      'Day Streak',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const Icon(
                  Icons.local_fire_department,
                  size: 48,
                  color: Color(0xFFFF6B35),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: habits.length,
              itemBuilder: (context, index) {
                return DashboardHabitCard(
                  name: habits[index]['name'],
                  icon: habits[index]['icon'],
                  color: habits[index]['color'],
                  isCompleted: habits[index]['isCompleted'],
                  progress: habits[index]['progress'],
                  onMarkComplete: () => _markComplete(index),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF5B5FED),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

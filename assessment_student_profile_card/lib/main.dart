// Assessment — Student Profile Card App
// Covers: Dart basics, StatelessWidget, Scaffold, AppBar, Column, Row,
// Container, Padding, Text, CircleAvatar, Chip, ElevatedButton, SnackBar,
// and a separate function for the button action.

import 'package:flutter/material.dart';

void main() {
  runApp(const StudentProfileApp());
}

class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Profile',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const StudentProfileScreen(),
    );
  }
}

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  // Student data (Dart variables)
  final String name = 'Muhammad Abdul Hanan';
  final String regNo = 'SP23-BSE-000';
  final String department = 'Software Engineering';
  final String semester = '7th';
  final List<String> skills = const ['Flutter', 'Dart', 'Video Editing'];

  // Function called by the button
  void showDetails(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name • $regNo • $department • Semester $semester'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          const SizedBox(width: 10),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Profile'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Profile section
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue,
                  child: Text(
                    'MAH',
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'COMSATS University Islamabad, Attock Campus',
                  style: TextStyle(color: Colors.grey),
                ),
                const Divider(height: 30),

                // Student information
                infoRow(Icons.person, 'Name', name),
                infoRow(Icons.badge, 'Reg No', regNo),
                infoRow(Icons.school, 'Department', department),
                infoRow(Icons.calendar_month, 'Semester', semester),
                const SizedBox(height: 16),

                // Skills section
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Skills',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                // Wrap moves chips to the next line on small screens
                // (a plain Row overflows on narrow phones)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: skills
                      .map(
                        (skill) => Chip(
                          label: Text(skill),
                          avatar: const Icon(Icons.star, size: 16),
                          backgroundColor: Colors.blue.shade50,
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 24),

                // Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => showDetails(context),
                    child: const Text('Show Details'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

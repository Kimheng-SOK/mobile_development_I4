import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.menu, color: Colors.white, size: 28),
            const SizedBox(width: 8),
            const Text(
              'Dashboard',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF2196F3),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: _buildHeader('Kimheng SOK'),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: _buildStackStatCard(
                    'Courses',
                    '12',
                    '4 In Progress',
                    Icons.book_sharp,
                    Colors.blue.shade100,
                    Colors.blue,
                    Colors.blue.shade900,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStackStatCard(
                    'GPA',
                    '3.8',
                    'Top 15%',
                    Icons.emoji_events,
                    Colors.green.shade100,
                    Colors.green,
                    Colors.green.shade900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Column(
                children: [
                  _buildListItem('My Courses', Icons.book, Colors.blue),
                  const SizedBox(height: 8),
                  _buildListItem(
                    'Assignments',
                    Icons.assignment,
                    Colors.orange,
                    'Submit assignments',
                  ),
                  const SizedBox(height: 8),
                  _buildListItem('Exams', Icons.school, Colors.red),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListItem(
    String title,
    IconData icon,
    Color iconColor, [
    String? subtitle,
  ]) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      tileColor: Colors.grey.shade100.withOpacity(0.5),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle?.isEmpty ?? true ? 'View more details' : subtitle!,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
    );
  }

  Widget _buildStackStatCard(
    String label,
    String value,
    String subLabel,
    IconData icon,
    Color cardColor,
    Color iconColor,
    Color textColor,
  ) {
    return Stack(
      children: [
        Card(
          color: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            width: double.infinity,
            height: 160,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: textColor.withAlpha(700),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w600,
                    color: textColor.withAlpha(400),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subLabel,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600.withOpacity(0.8),
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Container(
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(icon, color: iconColor, size: 28),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(String name) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Hello, $name !',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 8),
            Icon(Icons.waving_hand, color: Colors.orange, size: 28),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'Here\' your overview',
          style: TextStyle(color: Colors.grey, fontSize: 18),
        ),
      ],
    );
  }
}

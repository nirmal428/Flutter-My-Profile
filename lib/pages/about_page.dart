
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Page Heading
            const Text(
              'About Me',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Introduction
            const Text(
              "Hello! I'm Nirmal Maurya, a Flutter Developer "
              "and AI/ML enthusiast from Lucknow, Uttar Pradesh.",
              style: TextStyle(
                fontSize: 17,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'My Journey',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'I have completed my B.Tech in Computer Science. '
              'I enjoy building mobile applications and exploring '
              'Artificial Intelligence and Machine Learning. '
              'My goal is to develop useful, user-friendly '
              'applications using modern technologies.',
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Technical Skills',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                'Flutter',
                'Dart',
                'Python',
                'Java',
                'SQL',
                'AI/ML',
                'Git & GitHub',
              ].map((skill) {
                return Chip(
                  label: Text(skill),
                  backgroundColor: Colors.blue.shade50,
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            const Text(
              'Education',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.school,
                color: Colors.blue,
                size: 32,
              ),
              title: Text('B.Tech - Computer Science'),
              subtitle: Text('BBDNIIT, Lucknow | 2026'),
            ),

            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.school,
                color: Colors.blue,
                size: 32,
              ),
              title: Text('Diploma - Mechanical Engineering'),
              subtitle: Text('Lucknow Polytechnic | 2023'),
            ),
          ],
        ),
      ),
    );
  }
}

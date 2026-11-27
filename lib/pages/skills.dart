
import 'package:flutter/material.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color primaryColor = Color(0xFF2563EB);

  final List<Map<String, dynamic>> skillCategories = const [
    {
      'title': 'Mobile Development',
      'icon': Icons.phone_android,
      'skills': ['Flutter', 'Dart', 'Provider', 'REST API'],
    },
    {
      'title': 'Programming Languages',
      'icon': Icons.code,
      'skills': ['Python', 'Java', 'SQL'],
    },
    {
      'title': 'AI & Machine Learning',
      'icon': Icons.psychology,
      'skills': ['Machine Learning', 'Deep Learning', 'NLP', 'PyTorch'],
    },
    {
      'title': 'Generative AI',
      'icon': Icons.smart_toy,
      'skills': ['LLMs', 'RAG', 'LangChain', 'AI Agents'],
    },
    {
      'title': 'Database & Analytics',
      'icon': Icons.storage,
      'skills': ['MySQL', 'Power BI', 'Pandas', 'NumPy'],
    },
    {
      'title': 'Tools & Platforms',
      'icon': Icons.build,
      'skills': ['Git', 'GitHub', 'Docker', 'Streamlit'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        title: const Text(
          'My Skills',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: backgroundColor,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Heading
            const Text(
              'Technical Skills',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Technologies and tools I use to build '
              'applications and intelligent solutions.',
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.blueGrey,
              ),
            ),

            const SizedBox(height: 28),

            // Skill Categories
            ...skillCategories.map((category) {
              return _buildSkillCard(category);
            }),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }

  Widget _buildSkillCard(Map<String, dynamic> category) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: Colors.grey.shade200,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // Category Heading
          Row(
            children: [
              Icon(
                category['icon'] as IconData,
                color: primaryColor,
                size: 25,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  category['title'] as String,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Individual Skills
          Wrap(
            spacing: 10,
            runSpacing: 10,

            children: (category['skills'] as List<String>)
                .map((skill) {

              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8),
                ),

                child: Text(
                  skill,
                  style: const TextStyle(
                    color: Color(0xFF1D4ED8),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );

            }).toList(),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  Future<void> openLink(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint('Could not open $url');
    }
  }

  final List<Map<String, dynamic>> projects = const [
    {
      'title': 'SnapClass - Face & Voice Attendance',
      'description':
          'An AI-based attendance system using facial recognition, '
          'voice recognition and QR code enrollment.',
      'technologies': [
        'Python',
        'Streamlit',
        'OpenCV',
        'Machine Learning',
        'Supabase'
      ],
      'github': 'https://github.com/nirmal428/snapclass-attendance-main',
      'demo': 'https://snapclass-attendance-main.vercel.app',
      'icon': Icons.face_retouching_natural,
    },
    {
      'title': 'Multi-Agent Research Assistant',
      'description':
          'An AI-powered research assistant that uses multiple agents '
          'to search, retrieve, analyze and generate research reports.',
      'technologies': [
        'Python',
        'LangChain',
        'LLMs',
        'RAG',
        'ChromaDB',
        'Streamlit'
      ],
      'github':
          'https://github.com/nirmal428/Multi-Agent-Research-Assistant',
      'demo': '',
      'icon': Icons.psychology,
    },
    {
      'title': 'GymVision - AI Fitness Coach',
      'description':
          'A real-time AI fitness coach that tracks exercise repetitions '
          'and provides workout form feedback using pose estimation.',
      'technologies': [
        'Python',
        'OpenCV',
        'MediaPipe',
        'Streamlit',
        'Groq API'
      ],
      'github': 'https://github.com/nirmal428/AI-GYM-Trainer',
      'demo': 'https://aigym-eight.vercel.app',
      'icon': Icons.fitness_center,
    },
    {
      'title': 'Diamond Price Prediction',
      'description':
          'A machine learning regression application that predicts '
          'diamond prices based on input features.',
      'technologies': [
        'Python',
        'Scikit-learn',
        'Flask',
        'Pandas'
      ],
      'github':
          'https://github.com/nirmal428/DiamondPricePrediction',
      'demo': '',
      'icon': Icons.diamond,
    },
    {
      'title': 'IPL Power BI Dashboard',
      'description':
          'An interactive dashboard for analyzing IPL statistics, '
          'team performance and player insights from 2008 to 2025.',
      'technologies': [
        'Power BI',
        'SQL',
        'Data Analytics'
      ],
      'github': 'https://github.com/nirmal428/IPL-Dashboard',
      'demo': '',
      'icon': Icons.bar_chart,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Projects'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          const Text(
            'My Projects',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Some of the projects I have developed using '
            'Flutter, AI/ML and modern technologies.',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 20),

          ...projects.map((project) {
            return ProjectCard(
              title: project['title'],
              description: project['description'],
              technologies: List<String>.from(
                project['technologies'],
              ),
              icon: project['icon'],
              onGithub: () => openLink(project['github']),
              onDemo: project['demo'].isNotEmpty
                  ? () => openLink(project['demo'])
                  : null,
            );
          }),
        ],
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final List<String> technologies;
  final IconData icon;
  final VoidCallback onGithub;
  final VoidCallback? onDemo;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.technologies,
    required this.icon,
    required this.onGithub,
    this.onDemo,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Project Icon and Title
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue.shade50,
                  child: Icon(
                    icon,
                    color: Colors.blue,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Description
            Text(
              description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 14),

            // Technology Chips
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: technologies.map((tech) {
                return Chip(
                  label: Text(
                    tech,
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: Colors.blue.shade50,
                  side: BorderSide.none,
                );
              }).toList(),
            ),

            const SizedBox(height: 10),

            // Buttons
            Wrap(
              spacing: 10,
              children: [
                OutlinedButton.icon(
                  onPressed: onGithub,
                  icon: const Icon(Icons.code),
                  label: const Text('GitHub'),
                ),

                if (onDemo != null)
                  ElevatedButton.icon(
                    onPressed: onDemo,
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('Live Demo'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

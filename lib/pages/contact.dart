
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  // Function to open external links
  Future<void> openLink(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint('Could not open $url');
    }
  }

  // Function to send email
  Future<void> sendEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'mauryanirmal763@gmail.com',
      queryParameters: {
        'subject': 'Contact from Flutter Portfolio',
        'body': 'Hello Nirmal,',
      },
    );

    if (!await launchUrl(emailUri)) {
      debugPrint('Could not open email application');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Me'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Heading
            const Text(
              "Let's Connect!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "I'm always open to discussing new opportunities, "
              "projects, and collaborations. Feel free to contact me!",
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            // Email
            contactCard(
              icon: Icons.email,
              title: 'Email',
              subtitle: 'mauryanirmal763@gmail.com',
              color: Colors.red,
              onTap: sendEmail,
            ),

            const SizedBox(height: 15),

            // Location
            contactCard(
              icon: Icons.location_on,
              title: 'Location',
              subtitle: 'Lucknow, Uttar Pradesh, India',
              color: Colors.green,
              onTap: () => openLink(
                'https://www.google.com/maps/search/?api=1&query=Lucknow',
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Connect With Me',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // GitHub
            socialButton(
              icon: Icons.code,
              title: 'GitHub',
              subtitle: 'View my repositories',
              color: Colors.black,
              onTap: () => openLink(
                'https://github.com/nirmal428',
              ),
            ),

            // LinkedIn
            socialButton(
              icon: Icons.work,
              title: 'LinkedIn',
              subtitle: 'Connect professionally',
              color: Colors.blue,
              onTap: () => openLink(
                'https://www.linkedin.com/in/nirmal-maurya/',
              ),
            ),

            // Instagram
            socialButton(
              icon: Icons.camera_alt,
              title: 'Instagram',
              subtitle: 'Follow me on Instagram',
              color: Colors.pink,
              onTap: () => openLink(
                'https://www.instagram.com/nirml_maurya/?hl=en',
              ),
            ),

            const SizedBox(height: 30),

            // Contact Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: sendEmail,
                icon: const Icon(Icons.send),
                label: const Text('Send Me an Email'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Center(
              child: Text(
                '© 2026 Nirmal Maurya. All Rights Reserved.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Contact Card
  Widget contactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  // Reusable Social Media Button
  Widget socialButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          icon,
          color: color,
          size: 30,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.open_in_new,
          size: 18,
        ),
      ),
    );
  }
}

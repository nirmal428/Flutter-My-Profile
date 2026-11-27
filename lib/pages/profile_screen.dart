
import 'package:flutter/material.dart';
import 'package:portfolio/pages/skills.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'about_page.dart';
import 'project.dart';
import 'contact.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Open social media links
  Future<void> openSocialMedia(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint('Could not open $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            // Profile Photo
            const CircleAvatar(
              radius: 75,
              backgroundColor: Color.fromARGB(255, 71, 176, 22),
              backgroundImage: AssetImage(
                'assets/images/profile.jpeg',
              ),
            ),

            const SizedBox(height: 15),

            // Name
            const Text(
              'Nirmal Maurya',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Profession
            const Text(
              'Flutter Developer | AI/ML Enthusiast',
              style: TextStyle(
                fontSize: 15,
                color: Colors.black,
              ),
            ),
            
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutPage(),
                  ),
                );
              },
              child: const Text('About Me',
              style: TextStyle(
                        height: 1.8,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),),
              
            ),

            const SizedBox(height: 25),

            // About Me
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [

                    SizedBox(height: 10),

                    Text(
                      'I am a developer interested in Flutter, '
                      'Artificial Intelligence and building '
                      'modern mobile applications.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
 
            
            const SizedBox(height: 20),

            // Skills Heading
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'My Skills',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Skills
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text('Flutter')),
                Chip(label: Text('Dart')),
                Chip(label: Text('Python')),
                Chip(label: Text('SQL')),
                Chip(label: Text('AI/ML')),
              ],
            ),

            const SizedBox(height: 12),
            // View All Skills Button
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SkillsPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text('View All Skills'),
              ),
            ),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProjectsPage(),
                  ),
                );
              },
              icon: const Icon(Icons.work),
              label: const Text('View Projects'),
            ),


            const SizedBox(height: 25),

            // Social Media Heading
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Connect With Me',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Social Media Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // GitHub
                IconButton(
                  onPressed: () {
                    openSocialMedia(
                      'https://github.com/nirmal428',
                    );
                  },
                  icon: const FaIcon(FontAwesomeIcons.github),
                  iconSize: 32,
                  color: Colors.black,
                  tooltip: 'GitHub',
                ),

                const SizedBox(width: 20),

                // LinkedIn
                IconButton(
                  onPressed: () {
                    openSocialMedia(
                      'https://www.linkedin.com/in/nirmal-maurya/',
                    );
                  },
                  icon: const FaIcon(FontAwesomeIcons.linkedin),
                  iconSize: 32,
                  color: Colors.blue,
                  tooltip: 'LinkedIn',
                ),

                const SizedBox(width: 20),

                // Instagram
                IconButton(
                  onPressed: () {
                    openSocialMedia(
                      'https://www.instagram.com/nirml_maurya/?hl=en',
                    );
                  },
                  icon: const FaIcon(FontAwesomeIcons.instagram),
                  iconSize: 32,
                  color: Colors.pink,
                  tooltip: 'Instagram',
                ),
              ],
            ),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactPage(),
                  ),
                );
              },
              icon: const Icon(Icons.contact_mail),
              label: const Text('Contact Me'),
            ),

            

            const SizedBox(height: 20),
            // Email
            const ListTile(
              leading: Icon(
                Icons.email,
                color: Colors.blue,
              ),
              title: Text('Email'),
              subtitle: Text('mauryanirmal763@gmail.com'),
            ),

            // Location
            const ListTile(
              leading: Icon(
                Icons.location_on,
                color: Colors.blue,
              ),
              title: Text('Location'),
              subtitle: Text('Lucknow, Uttar Pradesh'),
            ),
          ],
        ),
      ),
    );
  }
}

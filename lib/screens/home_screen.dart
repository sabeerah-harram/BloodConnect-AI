import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/preferences_service.dart';

import 'login_screen.dart';
import 'donor_list_screen.dart';
import 'blood_request_screen.dart';
import 'blood_request_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService authService = AuthService();
  final PreferencesService preferencesService = PreferencesService();

  String userName = 'Welcome';

  @override
  void initState() {
    super.initState();
    loadUserName();
  }

  // Load saved name and update it from the logged-in account
  Future<void> loadUserName() async {
    final savedName = await preferencesService.getUserName();

    final currentUser = authService.currentUser;

    final accountName =
        currentUser?.displayName ?? currentUser?.email?.split('@').first;

    final name = (accountName != null && accountName.trim().isNotEmpty)
        ? accountName
        : (savedName ?? 'Welcome');

    if (accountName != null && accountName.trim().isNotEmpty) {
      await preferencesService.saveUserName(name);
    }

    if (!mounted) return;

    setState(() {
      userName = name;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      appBar: AppBar(
        title: const Text(
          'BloodConnect AI',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC62828),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // Navigation Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFC62828)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.water_drop, size: 55, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'BloodConnect AI',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Color(0xFFC62828)),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.people, color: Color(0xFFC62828)),
              title: const Text('Donor List'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DonorListScreen(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.add_circle, color: Color(0xFFC62828)),
              title: const Text('Blood Request'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BloodRequestScreen(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.list_alt, color: Color(0xFFC62828)),
              title: const Text('View Requests'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BloodRequestListScreen(),
                  ),
                );
              },
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.logout, color: Color(0xFFC62828)),
              title: const Text('Logout'),
              onTap: () async {
                await authService.logout();

                if (!context.mounted) return;

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),

      // Home Screen Body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, $userName! ❤️',
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8E1717),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Donate Blood, Save Lives!',
                style: TextStyle(fontSize: 17, color: Colors.black87),
              ),

              const SizedBox(height: 20),

              // Banner Image
              Image.asset(
                'assets/images/homescreen.webp',
                width: double.infinity,
                height: 220,
                fit: BoxFit.fill,
              ),

              const SizedBox(height: 25),

              _homeCard(
                context,
                icon: Icons.people,
                title: 'Donor List',
                subtitle: 'Find available blood donors',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DonorListScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              _homeCard(
                context,
                icon: Icons.bloodtype,
                title: 'Blood Request',
                subtitle: 'Request blood for a patient',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BloodRequestScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              _homeCard(
                context,
                icon: Icons.list_alt,
                title: 'View Requests',
                subtitle: 'See all submitted blood requests',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BloodRequestListScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'Together, We Can Save Lives ❤️',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFC62828),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable Home Card
  Widget _homeCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),

      child: ListTile(
        contentPadding: const EdgeInsets.all(15),

        leading: CircleAvatar(
          backgroundColor: const Color(0xFFFFE0E0),
          radius: 27,
          child: Icon(icon, color: const Color(0xFFC62828), size: 28),
        ),

        title: Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),

        subtitle: Text(subtitle),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Color(0xFFC62828),
          size: 18,
        ),

        onTap: onTap,
      ),
    );
  }
}

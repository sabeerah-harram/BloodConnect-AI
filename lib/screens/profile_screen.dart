
import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService authService = AuthService();
  final TextEditingController nameController =
      TextEditingController();

  UserModel? userProfile;

  bool isLoading = true;
  bool isSaving = false;

  String? errorMessage;

  static const Color primaryRed = Color(0xFFC62828);

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  // Load profile information from Firestore.
  Future<void> loadProfile() async {
    try {
      final user = authService.currentUser;

      if (user == null) {
        throw Exception('No logged-in user found.');
      }

      final profile =
          await authService.getUserProfile(user.uid);

      if (!mounted) return;

      setState(() {
        userProfile = profile;
        isLoading = false;

        if (profile == null) {
          errorMessage =
              'Profile information was not found.';
        }
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage =
            'Unable to load your profile. Please try again.';
      });
    }
  }

  // Edit the user's name.
  Future<void> editProfileName() async {
    if (userProfile == null) return;

    nameController.text = userProfile!.name;

final messenger = ScaffoldMessenger.of(context);

await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit Your Name'),
          content: TextField(
            controller: nameController,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          actions: [
            TextButton(
              onPressed: isSaving
                  ? null
                  : () {
                      Navigator.pop(dialogContext);
                    },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: isSaving
                  ? null
                  : () async {
                      final newName =
                          nameController.text.trim();

                      if (newName.isEmpty) {
                        ScaffoldMessenger.of(dialogContext)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please enter your name.',
                            ),
                          ),
                        );
                        return;
                      }

                      if (newName == userProfile!.name) {
                        Navigator.pop(dialogContext);
                        return;
                      }

                      setState(() {
                        isSaving = true;
                      });

                      try {
                        await authService.updateUserName(
                          userProfile!.uid,
                          newName,
                        );

                        if (!mounted) return;

                        setState(() {
                          userProfile = UserModel(
                            uid: userProfile!.uid,
                            name: newName,
                            email: userProfile!.email,
                            photoUrl: userProfile!.photoUrl,
                          );

                          isSaving = false;
                        });

                       if (!dialogContext.mounted) return;

Navigator.pop(dialogContext);

messenger.showSnackBar(
  const SnackBar(
    content: Text('Name updated successfully!'),
  ),
);
                      }  catch (e) {
  if (!mounted || !dialogContext.mounted) return;

  setState(() {
    isSaving = false;
  });

  messenger.showSnackBar(
    const SnackBar(
      content: Text('Unable to update your name.'),
    ),
  );

                        ScaffoldMessenger.of(dialogContext)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Unable to update your name.',
                            ),
                          ),
                        );
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryRed,
                foregroundColor: Colors.white,
              ),
              child: isSaving
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Save'),
            ),
          ],
        );
      },
    );

    if (mounted && isSaving) {
      setState(() {
        isSaving = false;
      });
    }
  }

  // Reusable profile information card.
  Widget profileItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFFFE0E0),
          child: Icon(
            icon,
            color: primaryRed,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        subtitle: SelectableText(
          value,
          style: const TextStyle(fontSize: 15),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: primaryRed,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: primaryRed,
              ),
            )
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: primaryRed,
                          size: 55,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              isLoading = true;
                              errorMessage = null;
                            });

                            loadProfile();
                          },
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  ),
                )
              : userProfile == null
                  ? const Center(
                      child: Text('No profile available.'),
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),

                          const CircleAvatar(
                            radius: 55,
                            backgroundColor:
                                Color(0xFFFFDADA),
                            child: Icon(
                              Icons.person,
                              size: 65,
                              color: primaryRed,
                            ),
                          ),

                          const SizedBox(height: 18),

                          Text(
                            userProfile!.name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8E1717),
                            ),
                          ),

                          const SizedBox(height: 12),

                          ElevatedButton.icon(
                            onPressed: editProfileName,
                            icon: const Icon(Icons.edit),
                            label: const Text('Edit Profile'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryRed,
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: 22,
                                vertical: 12,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          const Text(
                            'BloodConnect AI Member',
                            style: TextStyle(
                              color: Colors.black54,
                            ),
                          ),

                          const SizedBox(height: 30),

                          profileItem(
                            icon: Icons.person_outline,
                            title: 'Full Name',
                            value: userProfile!.name,
                          ),

                          profileItem(
                            icon: Icons.email_outlined,
                            title: 'Email Address',
                            value: userProfile!.email,
                          ),

                          profileItem(
                            icon: Icons.verified_user_outlined,
                            title: 'User ID',
                            value: userProfile!.uid,
                          ),
                        ],
                      ),
                    ),
    );
  }
}

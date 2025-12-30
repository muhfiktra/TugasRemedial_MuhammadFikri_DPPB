import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 55,
                backgroundColor: Colors.indigo,
                child: Icon(Icons.person, size: 55, color: Colors.white),
              ),
              const SizedBox(height: 20),

              Text(
                'Muhammad Fikri',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),

              Text(
                'NIM: 707012400073',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 4),

              Text(
                'fikri@student.ac.id',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.settings),
                  label: const Text('Pengaturan'),
                  onPressed: () {
                    Navigator.pushNamed(context, '/settings');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

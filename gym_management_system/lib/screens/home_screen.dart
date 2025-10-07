
import './all_fees_screen.dart';
import 'package:flutter/material.dart';
import './member_list_screen.dart';
import './add_member_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gym Management System'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MemberListScreen()),
                );
              },
              child: const Text('Member Management'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AllFeesScreen()),
                );
              },
              child: const Text('Fees Management'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddMemberScreen()),
                );
              },
              child: const Text('New Member Registration'),
            ),
          ],
        ),
      ),
    );
  }
}

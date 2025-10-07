
import 'package:flutter/material.dart';
import '../models/member.dart';
import '../services/database_service.dart';
import './edit_member_screen.dart';
import './fee_management_screen.dart';

class MemberDetailsScreen extends StatefulWidget {
  final Member member;

  const MemberDetailsScreen({super.key, required this.member});

  @override
  State<MemberDetailsScreen> createState() => _MemberDetailsScreenState();
}

class _MemberDetailsScreenState extends State<MemberDetailsScreen> {
  final DatabaseService _databaseService = DatabaseService();
  late Member _member;

  @override
  void initState() {
    super.initState();
    _member = widget.member;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_member.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditMemberScreen(member: _member),
                ),
              ).then((updatedMember) {
                if (updatedMember != null) {
                  setState(() {
                    _member = updatedMember;
                  });
                }
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await _databaseService.deleteMember(_member.id!);
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('ID: ${_member.id}'),
            Text('Contact: ${_member.contact}'),
            Text('Membership Plan: ${_member.membershipPlan}'),
            Row(
              children: [
                Text('Attendance: ${_member.attendance}'),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    _showAttendanceDialog();
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FeeManagementScreen(memberId: _member.id!),
                  ),
                );
              },
              child: const Text('Manage Fees'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAttendanceDialog() {
    showDialog(
      context: context,
      builder: (context) {
        String attendance = _member.attendance;
        return AlertDialog(
          title: const Text('Update Attendance'),
          content: TextField(
            onChanged: (value) {
              attendance = value;
            },
            controller: TextEditingController(text: attendance),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                final updatedMember = Member(
                  id: _member.id,
                  name: _member.name,
                  contact: _member.contact,
                  membershipPlan: _member.membershipPlan,
                  attendance: attendance,
                );
                await _databaseService.updateMember(updatedMember);
                setState(() {
                  _member = updatedMember;
                });
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}

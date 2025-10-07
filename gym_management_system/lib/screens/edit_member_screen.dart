
import 'package:flutter/material.dart';
import '../models/member.dart';
import '../services/database_service.dart';

class EditMemberScreen extends StatefulWidget {
  final Member member;

  const EditMemberScreen({super.key, required this.member});

  @override
  State<EditMemberScreen> createState() => _EditMemberScreenState();
}

class _EditMemberScreenState extends State<EditMemberScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _contactController;
  late TextEditingController _membershipPlanController;

  final DatabaseService _databaseService = DatabaseService();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.member.name);
    _contactController = TextEditingController(text: widget.member.contact);
    _membershipPlanController = TextEditingController(text: widget.member.membershipPlan);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Member'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(labelText: 'Contact'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a contact number';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _membershipPlanController,
                decoration: const InputDecoration(labelText: 'Membership Plan'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a membership plan';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final updatedMember = Member(
                      id: widget.member.id,
                      name: _nameController.text,
                      contact: _contactController.text,
                      membershipPlan: _membershipPlanController.text,
                      attendance: widget.member.attendance,
                    );
                    await _databaseService.updateMember(updatedMember);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Update Member'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

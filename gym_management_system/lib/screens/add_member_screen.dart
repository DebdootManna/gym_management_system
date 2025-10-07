
import 'package:flutter/material.dart';
import '../models/member.dart';
import '../services/database_service.dart';

class AddMemberScreen extends StatefulWidget {
  const AddMemberScreen({super.key});

  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();
  final _membershipPlanController = TextEditingController();

  final DatabaseService _databaseService = DatabaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Member'),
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
                    final newMember = Member(
                      name: _nameController.text,
                      contact: _contactController.text,
                      membershipPlan: _membershipPlanController.text,
                      attendance: '-', // Default attendance
                    );
                    await _databaseService.insertMember(newMember);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add Member'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import '../models/fee.dart';
import '../services/database_service.dart';

class AddFeeScreen extends StatefulWidget {
  final int memberId;

  const AddFeeScreen({super.key, required this.memberId});

  @override
  State<AddFeeScreen> createState() => _AddFeeScreenState();
}

class _AddFeeScreenState extends State<AddFeeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _paymentStatusController = TextEditingController();
  final _dueDateController = TextEditingController();
  final _paymentHistoryController = TextEditingController();

  final DatabaseService _databaseService = DatabaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Fee'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _paymentStatusController,
                decoration: const InputDecoration(labelText: 'Payment Status'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a payment status';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _dueDateController,
                decoration: const InputDecoration(labelText: 'Due Date'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a due date';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _paymentHistoryController,
                decoration: const InputDecoration(labelText: 'Payment History'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter payment history';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final newFee = Fee(
                      memberId: widget.memberId,
                      paymentStatus: _paymentStatusController.text,
                      dueDate: _dueDateController.text,
                      paymentHistory: _paymentHistoryController.text,
                    );
                    await _databaseService.insertFee(newFee);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add Fee'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import '../models/fee.dart';
import '../models/member.dart';
import '../services/database_service.dart';

class AllFeesScreen extends StatefulWidget {
  const AllFeesScreen({super.key});

  @override
  State<AllFeesScreen> createState() => _AllFeesScreenState();
}

class _AllFeesScreenState extends State<AllFeesScreen> {
  final DatabaseService _databaseService = DatabaseService();

  Future<Map<String, List<Fee>>> _getFees() async {
    final members = await _databaseService.getMembers();
    final fees = <String, List<Fee>>{};
    for (final member in members) {
      final memberFees = await _databaseService.getFees(member.id!);
      if (memberFees.isNotEmpty) {
        fees[member.name] = memberFees;
      }
    }
    return fees;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Fees'),
      ),
      body: FutureBuilder<Map<String, List<Fee>>>(
        future: _getFees(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No fees found.'));
          }
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final memberName = snapshot.data!.keys.elementAt(index);
              final memberFees = snapshot.data![memberName]!;
              return ExpansionTile(
                title: Text(memberName),
                children: memberFees.map((fee) {
                  return ListTile(
                    title: Text('Due Date: ${fee.dueDate}'),
                    subtitle: Text('Status: ${fee.paymentStatus}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        _showUpdateFeeDialog(fee);
                      },
                    ),
                  );
                }).toList(),
              );
            },
          );
        },
      ),
    );
  }

  void _showUpdateFeeDialog(Fee fee) {
    showDialog(
      context: context,
      builder: (context) {
        String paymentStatus = fee.paymentStatus;
        String dueDate = fee.dueDate;
        String paymentHistory = fee.paymentHistory;
        return AlertDialog(
          title: const Text('Update Fee'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                onChanged: (value) {
                  paymentStatus = value;
                },
                controller: TextEditingController(text: paymentStatus),
                decoration: const InputDecoration(labelText: 'Payment Status'),
              ),
              TextField(
                onChanged: (value) {
                  dueDate = value;
                },
                controller: TextEditingController(text: dueDate),
                decoration: const InputDecoration(labelText: 'Due Date'),
              ),
              TextField(
                onChanged: (value) {
                  paymentHistory = value;
                },
                controller: TextEditingController(text: paymentHistory),
                decoration: const InputDecoration(labelText: 'Payment History'),
              ),
            ],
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
                final updatedFee = Fee(
                  id: fee.id,
                  memberId: fee.memberId,
                  paymentStatus: paymentStatus,
                  dueDate: dueDate,
                  paymentHistory: paymentHistory,
                );
                await _databaseService.updateFee(updatedFee);
                setState(() {});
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

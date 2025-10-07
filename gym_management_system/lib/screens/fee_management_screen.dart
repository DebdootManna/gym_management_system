
import 'package:flutter/material.dart';
import '../models/fee.dart';
import '../services/database_service.dart';
import './add_fee_screen.dart';

class FeeManagementScreen extends StatefulWidget {
  final int memberId;

  const FeeManagementScreen({super.key, required this.memberId});

  @override
  State<FeeManagementScreen> createState() => _FeeManagementScreenState();
}

class _FeeManagementScreenState extends State<FeeManagementScreen> {
  final DatabaseService _databaseService = DatabaseService();

  Future<List<Fee>> _getFees() async {
    return await _databaseService.getFees(widget.memberId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fee Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddFeeScreen(memberId: widget.memberId),
                ),
              ).then((_) => setState(() {}));
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Fee>>(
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
              final fee = snapshot.data![index];
              return ListTile(
                title: Text('Due Date: ${fee.dueDate}'),
                subtitle: Text('Status: ${fee.paymentStatus}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    await _databaseService.deleteFee(fee.id!);
                    setState(() {});
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

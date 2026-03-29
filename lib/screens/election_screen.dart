import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vote_point/core/utils.dart';
import 'package:vote_point/screens/election_summary.dart';
import '../../models/election.dart';
import '../../services/election_service.dart';
import '../../core/auth_provider.dart';

class ElectionsListScreen extends StatefulWidget {
  const ElectionsListScreen({super.key});

  @override
  State<ElectionsListScreen> createState() => _ElectionsListScreenState();
}

class _ElectionsListScreenState extends State<ElectionsListScreen> {

  List<Election> elections = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    loadElections();
  }

Future<void> loadElections() async {
  try {
    final data = await ElectionService.getMyElections();

    if (! mounted) return;

    setState(() {
      elections = data;
    });

  } catch (e) {

    print("LOAD ELECTION ERROR: $e");

    if (!mounted) return;

    setState(() {
      error = e.toString();   // show real error
    });
  }

  if (!mounted) return;

  setState(() {
    loading = false;
  });
}

  @override
  Widget build(BuildContext context) {

    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Elections"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthProvider>().logout();
            },
          ),
        ],
      ),

      body: error.isNotEmpty
          ? Center(child: Text(error))
          : elections.isEmpty
              ? const Center(
                  child: Text("No accredited elections available"),
                )
              : ListView.builder(
                  itemCount: elections.length,
                  itemBuilder: (context, index) {

                    final election = elections[index];

                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),

                      child: ListTile(
                        title: Text(
                          election.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(
                          "Start: ${formatDate(election.startTime)}\n"
                          "End: ${formatDate(election.endTime)}",
                        ),

                        trailing: const Icon(Icons.arrow_forward_ios),

                        onTap: () {

                          // Next screen later
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ElectionSummaryScreen(election: election),
                            ),
                          );

                        },
                      ),
                    );
                  },
                ),
    );
  }
}
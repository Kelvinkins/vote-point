import 'package:flutter/material.dart';
import 'package:vote_point/core/utils.dart';
import 'package:vote_point/screens/election_detail.dart';
import '../../models/election.dart';
import '../../services/election_service.dart';

class ElectionSummaryScreen extends StatelessWidget {
  final Election election;

  const ElectionSummaryScreen({super.key, required this.election});

  Future<void> startVoting(BuildContext context) async {
    try {
      final sessionId = await ElectionService.requestVotingToken(election.id);

      if (!context.mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              VotingScreen(election: election, sessionId: sessionId),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Unable to start voting")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(election.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Important Notice",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            const Text(
              "• Once you start voting you must complete it within the session time.\n"
              "• You can only vote once.\n"
              "• Ensure you select the correct party before submitting.",
            ),

            const SizedBox(height: 30),

            Text(
              "Election: ${election.name}",
              style: const TextStyle(fontSize: 18),
            ),

            Text(
              "Start: ${formatDate(election.startTime)}\n"
              "End: ${formatDate(election.endTime)}",
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => startVoting(context),
                child: const Text("Start Voting"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

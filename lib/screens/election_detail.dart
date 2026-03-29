import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/election.dart';
import '../../models/party.dart';
import '../../services/party_service.dart';
import '../../services/election_service.dart';

class VotingScreen extends StatefulWidget {

  final Election election;
  final String sessionId;

  const VotingScreen({
    super.key,
    required this.election,
    required this.sessionId,
  });

  @override
  State<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends State<VotingScreen> {

  List<Party> parties = [];
  int? selectedParty;

  int remainingSeconds = 600; // 10 min session
  Timer? timer;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadParties();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (t) {
        if (remainingSeconds == 0) {
          t.cancel();
          Navigator.pop(context);
          return;
        }

        setState(() {
          remainingSeconds--;
        });
      },
    );
  }

  Future<void> loadParties() async {

    final data =
        await PartyService.getElectionParties(widget.election.id);

    if (!mounted) return;

    setState(() {
      parties = data;
      loading = false;
    });
  }

  Future<void> submitVote() async {

    if (selectedParty == null) return;

    try {

      await ElectionService.castVote(
        widget.sessionId,
        selectedParty!,
        widget.election.id,
      );

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text("Vote Submitted"),
          content: Text("Your vote has been successfully recorded."),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to cast vote")),
      );

    }
  }

  String formatTime() {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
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
        title: Text(widget.election.name),
      ),

      body: Column(
        children: [

          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.red.shade100,
            width: double.infinity,
            child: Text(
              "Session expires in ${formatTime()}",
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: parties.length,
              itemBuilder: (context, index) {

                final party = parties[index];

                return RadioListTile<int>(
                  value: party.id,
                  groupValue: selectedParty,
                  title: Text(party.name),
                  subtitle: Text(party.abbreviation),
                  onChanged: (value) {
                    setState(() {
                      selectedParty = value;
                    });
                  },
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedParty == null
                    ? null
                    : submitVote,
                child: const Text("Submit Vote"),
              ),
            ),
          )
        ],
      ),
    );
  }
}
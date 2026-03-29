import '../core/api_client.dart';
import '../models/election.dart';

class ElectionService {
  static Future<List<Election>> getMyElections() async {
    final res = await ApiClient.dio.get("/api/voter/elections");

    if (res.statusCode != 200 || res.data == null) {
      return [];
    }

    final List data = res.data as List;

    return data
        .map((e) => Election.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<String> requestVotingToken(int electionId) async {
    try{
    final res = await ApiClient.dio.get(
      "/api/elections/request-token/$electionId",
    );

    if (res.statusCode != 200 || res.data == null) {
      throw Exception("Failed to start voting session");
    }

    return res.data["session_id"];
    } catch (e) {
      print("REQUEST TOKEN ERROR: $e");
      throw Exception("Failed to start voting session");
    }
  }

  // Cast vote
  static Future<void> castVote(String sessionId, int partyId, int electionId) async {
    try{
    final res = await ApiClient.dio.post(
      "/api/vote",
      data: {"session_id": sessionId, "party_id": partyId, "election_id": electionId},
    );

    if (res.statusCode != 200) {
      throw Exception("Failed to cast vote");
    }
    } catch (e) {
      print("CAST VOTE ERROR: $e");
      throw Exception("Failed to cast vote");
    }
  }
}

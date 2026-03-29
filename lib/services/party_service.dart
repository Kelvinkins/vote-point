import '../core/api_client.dart';
import '../models/party.dart';

class PartyService {

  static Future<List<Party>> getElectionParties(int electionId) async {

    final res = await ApiClient.dio.get(
      "/api/parties/$electionId",
    );

    final List data = res.data ?? [];

    return data.map((e) => Party.fromJson(e)).toList();
  }
}
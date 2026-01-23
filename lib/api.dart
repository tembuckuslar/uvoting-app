import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  // Adjust baseUrl depending on emulator/device
  static const String baseUrl = "http://10.0.2.2:3000/api"; // Android emulator
  // For iOS simulator: "http://localhost:3000/api"
  static const String baseUrl2= "http://localhost:3000/api";

  /// Fetch all positions (e.g. President, Secretary, Treasurer)
  static Future<List<String>> getPositions() async {
    final response = await http.get(Uri.parse("$baseUrl/positions"));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((p) => p.toString()).toList();
    } else {
      throw Exception("Failed to load positions");
    }
  }

  /// Fetch candidates for a given position
  static Future<List<String>> getCandidates(String position) async {
    final response = await http.get(Uri.parse("$baseUrl/candidates/$position"));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((c) => c.toString()).toList();
    } else {
      throw Exception("Failed to load candidates");
    }
  }

  /// Fetch election results
  static Future<Map<String, int>> getResults(String electionId) async {
    final response = await http.get(Uri.parse("$baseUrl/vote/results/$electionId"));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return { for (var r in data) r["candidateName"]: r["totalVotes"] };
    } else {
      throw Exception("Failed to load results");
    }
  }

  /// Cast a vote
  static Future<bool> castVote(String candidateId, String electionId, String voterId) async {
    final response = await http.post(
      Uri.parse("$baseUrl/vote/cast"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "candidate": candidateId,
        "election": electionId,
        "voterId": voterId,
      }),
    );
    return response.statusCode == 200;
  }
}



import 'package:flutter/material.dart';
import '../api.dart';

class ResultsWidget extends StatefulWidget {
  final String electionId;
  const ResultsWidget({Key? key, required this.electionId}) : super(key: key);

  @override
  State<ResultsWidget> createState() => _ResultsWidgetState();
}

class _ResultsWidgetState extends State<ResultsWidget> {
  late Future<Map<String, int>> resultsFuture;

  @override
  void initState() {
    super.initState();
    resultsFuture = Api.getResults(widget.electionId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, int>>(
      future: resultsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No results yet"));
        }

        final results = snapshot.data!;
        return DataTable(
          columns: const [
            DataColumn(label: Text("Candidate")),
            DataColumn(label: Text("Total Votes")),
          ],
          rows: results.entries.map((entry) {
            return DataRow(cells: [
              DataCell(Text(entry.key)),
              DataCell(Text(entry.value.toString())),
            ]);
          }).toList(),
        );
      },
    );
  }
}

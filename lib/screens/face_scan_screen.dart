import 'package:flutter/material.dart';
import '../api.dart';
import 'vote_confirmation_screen.dart';
import 'already_vote_screen.dart';
import '../widgets/result_widgets.dart';


class FaceScanScreen extends StatefulWidget {
  final String candidate;
  const FaceScanScreen({super.key, required this.candidate});

  @override
  State<FaceScanScreen> createState() => _FaceScanScreenState();
}

class _FaceScanScreenState extends State<FaceScanScreen> {
  bool _isProcessing = false;
  late Future<Map<String, int>> resultsFuture;

  @override
  void initState() {
    super.initState();
    // Load results when screen opens
    resultsFuture = Api.getResults("EVOTE-2024");
  }

  void _cast() async {
    setState(() {
      _isProcessing = true;
    });

    try {
      final success = await Api.castVote(
        widget.candidate,
        "General Election",
        "EVOTE-2024",
      );

      if (!mounted) return;

      if (success) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const VoteConfirmationScreen(),
          ),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AlreadyVoteScreen()),
        );
      }

      // Refresh results after voting
      setState(() {
        resultsFuture = Api.getResults("EVOTE-2024");
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.toString()}")),
      );
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF87CEEB),
      appBar: AppBar(
        title: const Text("Identity Verification"),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1B3A57),
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Face scan UI
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _isProcessing ? Colors.green : Colors.white,
                        width: 4,
                      ),
                    ),
                  ),
                  Icon(
                    _isProcessing ? Icons.face_retouching_natural : Icons.face,
                    size: 120,
                    color: Colors.white,
                  ),
                  if (_isProcessing)
                    const SizedBox(
                      width: 230,
                      height: 230,
                      child: CircularProgressIndicator(
                        color: Colors.green,
                        strokeWidth: 4,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 40),
              const Text(
                "Face Recognition",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B3A57),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Casting vote for: ${widget.candidate}",
                style: const TextStyle(fontSize: 16, color: Color(0xFF1B3A57)),
              ),
              const SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B3A57),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  onPressed: _isProcessing ? null : _cast,
                  child: _isProcessing
                      ? const Text(
                    "PROCESSING...",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  )
                      : const Text(
                    "VERIFY & CONFIRM VOTE",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // ✅ Results widget added here
              Expanded(
                child: FutureBuilder<Map<String, int>>(
                  future: resultsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    } else if (snapshot.hasError) {
                      return Text("Error: ${snapshot.error}");
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Text("No results yet");
                    }

                    final results = snapshot.data!;
                    return ListView(
                      children: results.entries.map((entry) {
                        return ListTile(
                          title: Text(entry.key), // candidate name
                          trailing: Text("Votes: ${entry.value}"),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


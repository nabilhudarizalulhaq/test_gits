import 'package:flutter/material.dart';

class DanseRangking extends StatefulWidget {
  const DanseRangking({super.key});

  @override
  State<DanseRangking> createState() => _DanseRangkingState();
}

class _DanseRangkingState extends State<DanseRangking> {
  final TextEditingController playerScoresController = TextEditingController();
  final TextEditingController gitsScoresController = TextEditingController();

  List<int> gitsRanks = [];

  // ============= FUNGSI DENSE RANKING (BENAR SESUAI SOAL) =============
  List<int> denseRanking(List<int> leaderboard, List<int> gitsScores) {
    // Leaderboard sudah dalam urutan: terbesar → terkecil (sesuai soal)
    // Buat skor unik tanpa mengubah urutan
    List<int> uniqueScores = [];
    for (int score in leaderboard) {
      if (!uniqueScores.contains(score)) {
        uniqueScores.add(score);
      }
    }

    List<int> result = [];

    for (int gScore in gitsScores) {
      int rank = uniqueScores.length + 1; // default: posisi paling bawah

      for (int i = 0; i < uniqueScores.length; i++) {
        if (gScore >= uniqueScores[i]) {
          rank = i + 1;
          break;
        }
      }

      result.add(rank);
    }

    return result;
  }

  void calculateRanking() {
    // Parsing leaderboard
    List<int> leaderboard = playerScoresController.text
        .split(" ")
        .where((e) => e.trim().isNotEmpty)
        .map(int.parse)
        .toList();

    // Parsing skor GITS
    List<int> gitsScores = gitsScoresController.text
        .split(" ")
        .where((e) => e.trim().isNotEmpty)
        .map(int.parse)
        .toList();

    setState(() {
      gitsRanks = denseRanking(leaderboard, gitsScores);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dense Ranking – GITS")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // INPUT LEADERBOARD
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Daftar Skor Pemain (Leaderboard)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: playerScoresController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Contoh: 100 100 50 40 40 20 10",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // INPUT SKOR GITS
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Skor GITS di Setiap Permainan",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: gitsScoresController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Contoh: 5 25 50 120",
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calculateRanking,
                child: const Text("Hitung Ranking GITS"),
              ),
            ),

            const SizedBox(height: 16),

            // HASIL RANKING
            if (gitsRanks.isNotEmpty)
              Card(
                color: Colors.green.shade50,
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        "Hasil Ranking GITS",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        gitsRanks.join(" "),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 24),

            // PENJELASAN MATEMATIS
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Penjelasan Matematis Dense Ranking:\n\n"
                  "• Leaderboard dalam urutan skor dari tertinggi → terendah.\n"
                  "• Skor duplikat mendapat ranking yang sama.\n"
                  "• Ranking berikutnya dihitung berdasarkan posisi skor unik sebelumnya.\n\n"
                  "Contoh Soal:\n"
                  "Leaderboard: 100, 100, 50, 40, 40, 20, 10\n"
                  "Skor Unik: 100, 50, 40, 20, 10\n\n"
                  "Skor GITS: 5   → rank 6\n"
                  "Skor GITS: 25  → rank 4\n"
                  "Skor GITS: 50  → rank 2\n"
                  "Skor GITS: 120 → rank 1",
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

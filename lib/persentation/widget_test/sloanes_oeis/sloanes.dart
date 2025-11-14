import 'package:flutter/material.dart';

class Sloanes extends StatefulWidget {
  const Sloanes({super.key});

  @override
  State<Sloanes> createState() => _SloanesState();
}

class _SloanesState extends State<Sloanes> {
  final TextEditingController inputController = TextEditingController();
  String output = "";
  String mathExplanation = "";

  // Rumus A000124
  int a000124(int n) {
    return 1 + (n * (n - 1) ~/ 2);
  }

  void generate() {
    int? n = int.tryParse(inputController.text);
    if (n == null || n <= 0) {
      setState(() {
        output = "Input tidak valid!";
        mathExplanation = "";
      });
      return;
    }

    List<String> result = List.generate(n, (i) => a000124(i + 1).toString());

    setState(() {
      output = result.join("-");
      mathExplanation =
          "Rumus A000124 (OEIS):\n"
          "a(n) = 1 + n(n - 1)/2\n\n"
          "Untuk input N = $n:\n"
          "Elemen terakhir = 1 + $n(${n - 1})/2 = ${a000124(n)}.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "A000124 - Sloane's Sequence",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Masukkan angka untuk menghasilkan deret A000124:",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // INPUT FIELD
            TextField(
              controller: inputController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan N",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.numbers),
              ),
            ),

            const SizedBox(height: 20),

            // BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: generate,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.green.shade600,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Generate", style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 25),

            // CARD VIEW HASIL
            if (output.isNotEmpty)
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Hasil Deret:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        output,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 15),

            // CARD PENJELASAN MATEMATIS
            if (mathExplanation.isNotEmpty)
              Card(
                color: Colors.green.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    mathExplanation,
                    style: const TextStyle(fontSize: 16, height: 1.4),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

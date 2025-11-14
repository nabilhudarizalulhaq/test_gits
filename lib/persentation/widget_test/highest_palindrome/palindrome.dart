import 'package:flutter/material.dart';

class Palindrome extends StatefulWidget {
  const Palindrome({super.key});

  @override
  State<Palindrome> createState() => _palindromeState();
}

class _palindromeState extends State<Palindrome> {
  final TextEditingController stringController = TextEditingController();
  final TextEditingController kController = TextEditingController();

  String result = "";

  // ======== VARIABEL TAMBAHAN UNTUK PENJELASAN DINAMIS ==========
  bool initialPalindrome = false;
  int usedChanges = 0;
  int remainingK = 0;

  // ============================================================
  //                 REKURSIF PALINDROME FUNCTION
  // ============================================================

  String highestPalindrome(String s, int k) {
    List<String> arr = s.split("");

    // Step 1 → minimal palindrome
    List<String>? minPal = makeMinPalindrome(arr, 0, arr.length - 1, k);

    if (minPal == null) return "-1";

    // Menghitung penggunaan perubahan untuk step 1
    // ignore: unused_local_variable
    int usedForMin = countDifferences(s, minPal.join(""));

    // Step 2 → maximize
    List<String> hiPal = maximizePalindrome(minPal, 0, arr.length - 1, k);

    // Menghitung total perubahan
    int usedTotal = countDifferences(s, hiPal.join(""));

    usedChanges = usedTotal;
    remainingK = k - usedTotal;
    if (remainingK < 0) remainingK = 0;

    // Cek apakah string awal sudah palindrome
    initialPalindrome = isPalindrome(s);

    return hiPal.join("");
  }

  // -----------------------
  // Mengecek palindrome awal
  // -----------------------
  bool isPalindrome(String s) {
    int l = 0;
    int r = s.length - 1;
    while (l < r) {
      if (s[l] != s[r]) return false;
      l++;
      r--;
    }
    return true;
  }

  // Hitung perbedaan antara string awal dan hasil
  int countDifferences(String a, String b) {
    int c = 0;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) c++;
    }
    return c;
  }

  // -----------------------
  // Minimal palindrome (rekursif)
  // -----------------------
  List<String>? makeMinPalindrome(
    List<String> arr,
    int left,
    int right,
    int k,
  ) {
    if (left >= right) return arr;

    if (arr[left] == arr[right]) {
      return makeMinPalindrome(arr, left + 1, right - 1, k);
    }

    if (k <= 0) return null;

    String chosen = (arr[left].compareTo(arr[right]) > 0)
        ? arr[left]
        : arr[right];

    arr[left] = chosen;
    arr[right] = chosen;

    return makeMinPalindrome(arr, left + 1, right - 1, k - 1);
  }

  // -----------------------
  // Maksimalkan menjadi angka terbesar (rekursif)
  // -----------------------
  List<String> maximizePalindrome(
    List<String> arr,
    int left,
    int right,
    int k,
  ) {
    if (left > right) return arr;

    if (left == right) {
      if (k > 0) arr[left] = "9";
      return arr;
    }

    if (arr[left] == arr[right]) {
      if (arr[left] != "9" && k >= 2) {
        arr[left] = "9";
        arr[right] = "9";
        return maximizePalindrome(arr, left + 1, right - 1, k - 2);
      }
      return maximizePalindrome(arr, left + 1, right - 1, k);
    }

    if (k >= 1) {
      arr[left] = "9";
      arr[right] = "9";
      return maximizePalindrome(arr, left + 1, right - 1, k - 1);
    }

    return maximizePalindrome(arr, left + 1, right - 1, k);
  }

  // ============================================================
  //              UPDATE OTOMATIS SETIAP PERUBAHAN INPUT
  // ============================================================
  void updateResult() {
    String s = stringController.text;
    int? k = int.tryParse(kController.text);

    if (s.isEmpty || k == null) {
      setState(() => result = "");
      return;
    }

    String finalPal = highestPalindrome(s, k);

    setState(() {
      result = finalPal;
    });
  }

  @override
  void initState() {
    super.initState();
    stringController.addListener(updateResult);
    kController.addListener(updateResult);
  }

  @override
  void dispose() {
    stringController.dispose();
    kController.dispose();
    super.dispose();
  }

  // ============================================================
  //                        UI PAGE
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Highest Palindrome – Rekursif")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // INPUT STRING
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: stringController,
                  decoration: const InputDecoration(
                    labelText: "Input String Angka",
                    hintText: "Contoh: 3943",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // INPUT K
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: kController,
                  decoration: const InputDecoration(
                    labelText: "Maksimal Perubahan (k)",
                    hintText: "Contoh: 1",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // OUTPUT PALINDROME + PENJELASAN DINAMIS
            if (result.isNotEmpty)
              Column(
                children: [
                  Card(
                    color: Colors.blue.shade50,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Text(
                            "Highest Palindrome",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            result,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // PENJELASAN NILAI K DINAMIS
                  Card(
                    color: Colors.green.shade50,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Penjelasan Nilai k:",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "- k adalah jumlah maksimal perubahan digit yang boleh digunakan.\n",
                          ),

                          Text(
                            initialPalindrome
                                ? "• String awal SUDAH palindrome."
                                : "• String awal BUKAN palindrome.",
                          ),

                          Text("• Perubahan terpakai: $usedChanges"),
                          Text("• Sisa k: $remainingK\n"),

                          Text(
                            remainingK == 0
                                ? "Kesimpulan: k habis, sehingga tidak bisa ditingkatkan lagi."
                                : "Kesimpulan: masih ada sisa k, sehingga bisa dimaksimalkan.",
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

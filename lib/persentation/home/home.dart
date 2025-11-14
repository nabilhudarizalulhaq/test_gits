import 'package:flutter/material.dart';
import 'package:test_gits/persentation/widget_test/%20dense_ranking/denseRangking.dart';
import 'package:test_gits/persentation/widget_test/highest_palindrome/palindrome.dart';
import 'package:test_gits/persentation/widget_test/sloanes_oeis/sloanes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TEST GITS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _menuButton(context, "Sloeane's", const Sloanes()),
            const SizedBox(height: 20),
            _menuButton(context, "Dense Rangking", const DanseRangking()),
            const SizedBox(height: 20),
            _menuButton(context, "Palindrome", const Palindrome()),
          ],
        ),
      ),
    );
  }
}

Widget _menuButton(BuildContext context, String text, Widget page) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        backgroundColor: Colors.green.shade600,
      ),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

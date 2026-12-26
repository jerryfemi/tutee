import 'package:flutter/material.dart';

/// Spaced-repetition review (lesson words, top 1,000 words, slang, mistakes).
/// The scheduling logic is ready in domain/srs/sm2.dart; this screen is the
/// next piece of UI to build.
class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Review cards will appear here after your first lessons.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

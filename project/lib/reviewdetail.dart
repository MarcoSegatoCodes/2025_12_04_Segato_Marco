import 'package:project/reviews.dart';
import 'package:flutter/material.dart';

class ReviewDetail extends StatefulWidget {
  final Review ireview;

  const ReviewDetail({super.key, required this.ireview});

  @override
  State<ReviewDetail> createState() => _ReviewDetailState();
}

class _ReviewDetailState extends State<ReviewDetail> {
  late Review _currentReview;

  @override
  void initState() {
    super.initState();
    _currentReview = widget.ireview;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, _currentReview);
          },
        ),
        title: const Text("Dettaglio"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Review details:",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 25),
          Text(
            _currentReview.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          Text(
            "Comment: ${_currentReview.comment.toString()}",
            style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 10),
          Text(
            "Rating: ${_currentReview.rating.toString()}",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

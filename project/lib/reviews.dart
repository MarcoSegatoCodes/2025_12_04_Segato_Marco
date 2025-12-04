class Review {
  Review({required this.title, this.comment, required this.rating});

  String title;
  String? comment;
  int rating;
}

final List<Review> reviews = [];

import 'package:boardzone/models/accommodation.dart';
import 'package:boardzone/models/student.dart';

class Review {
  final int reviewId;
  final Accommodation accommodation;
  final Student student;
  int rating;
  String comment;
  DateTime date;

  Review({
    required this.reviewId,
    required this.accommodation,
    required this.student,
    required this.rating,
    required this.comment,
    DateTime? date,
  }) : date = date ?? DateTime.now();

   void deleteReview() {
    comment = '[deleted]';
  }
  void editReview(int newRating, String newComment) {
    rating = newRating;
    comment = newComment;
    date = DateTime.now();
}


  @override
  String toString() =>
      'Review($reviewId) rating:$rating comment:"$comment" date:$date';

}
import 'package:boardzone/models/accommodation.dart';
import 'package:boardzone/models/user.dart';
import 'package:boardzone/models/enums.dart';
import 'package:boardzone/models/booking.dart';
import 'package:boardzone/models/review.dart';
import 'package:boardzone/services/repository.dart';

class Student extends User{
  final int studentId;
  String university;
  String faculty;
  List<int> myBookings = [];
  List<int> myReviews = [];

  Student({
    required super.userId,
    required this.studentId,
    required super.name,
    required super.email,
    required super.password,
    required this.university,
    required this.faculty,
  }) : super(
          role: Role.Student,
        );

  List<Accommodation> searchAccommodation(AccommodationRepository repo,{String? location, double? maxPrice,String? type}){
    return repo.search(location: location,maxPrice: maxPrice, type: type);
  }
  Booking? bookAccommodation(AccommodationRepository repo, int accommodationId, DateTime start, DateTime end) {
    final booking = repo.createBooking(this, accommodationId, start, end);
    if (booking != null) myBookings.add(booking.bookingId);
    return booking;
  }
  Review? leaveReview(AccommodationRepository repo, int accommodationId, int rating, String comment) {
    final rev = repo.addReview(this, accommodationId, rating, comment);
    if (rev != null) myReviews.add(rev.reviewId);
    return rev;
  }
  @override
  String toString() => 'Student($studentId): $name <$email>';



}
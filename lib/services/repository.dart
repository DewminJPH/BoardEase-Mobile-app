import '../models/accommodation.dart';
import '../models/booking.dart';
import '../models/review.dart';
import '../models/student.dart';
import '../models/owner.dart';
import '../models/user.dart';

class AccommodationRepository {
  final List<Accommodation> accommodations = [];
  final List<Booking> bookings = [];
  final List<Review> reviews = [];
  final List<User> users = [];

  int _nextAccId = 1;
  int _nextBookingId = 1;
  int _nextReviewId = 1;

  Accommodation addAccommodation({
    required int ownerUserId,
    required String title,
    required String location,
    required double price,
    required String type,
    String description = '',
  }) {
    final acc = Accommodation(
      accommodationId: _nextAccId++,
      title: title,
      location: location,
      price: price,
      type: type,
      description: description,
    );
    accommodations.add(acc);
    return acc;
  }

  List<Accommodation> search({String? location, double? maxPrice, String? type}) {
    return accommodations.where((a) {
      if (location != null && !a.location.toLowerCase().contains(location.toLowerCase())) return false;
      if (maxPrice != null && a.price > maxPrice) return false;
      if (type != null && a.type.toLowerCase() != type.toLowerCase()) return false;
      return true;
    }).toList();
  }

  Accommodation? findById(int id) {
    for (final a in accommodations) {
      if (a.accommodationId == id) return a;
    }
    return null;
  }

  Booking? createBooking(Student student, int accommodationId, DateTime start, DateTime end) {
    final acc = findById(accommodationId);
    if (acc == null) return null;
    if (acc.status != 'available') return null;
    final booking = Booking(
      bookingId: _nextBookingId++,
      accommodation: acc,
      student: student,
      startDate: start,
      endDate: end,
    );
    bookings.add(booking);
    acc.updateStatus('booked');
    return booking;
  }

  bool cancelBooking(int bookingId) {
    final booking = bookings.firstWhere(
      (b) => b.bookingId == bookingId,
      orElse: () => throw StateError('not found'),
    );
    booking.cancelBooking();
    final acc = findById(booking.accommodation.accommodationId);
    if (acc != null) acc.updateStatus('available');
    return true;
  }

  Review? addReview(Student student, int accommodationId, int rating, String comment) {
    final acc = findById(accommodationId);
    if (acc == null) return null;
    final rev = Review(
      reviewId: _nextReviewId++,
      accommodation: acc,
      student: student,
      rating: rating,
      comment: comment,
    );
    reviews.add(rev);
    return rev;
  }
  bool updateAccommodation({
    required Owner owner,
    required int accommodationId,
    String? title,
    String? location,
    double? price,
    String? type,
    String? description,
    String? status,
  }) {
    final acc = findById(accommodationId);
    if (acc == null) return false;

    if (title != null) acc.title = title;
    if (location != null) acc.location = location;
    if (price != null) acc.price = price;
    if (type != null) acc.type = type;
    if (description != null) acc.description = description;
    if (status != null) acc.status = status;

    return true;
  }


  bool verifyAccommodation(int accommodationId) {
    final acc = findById(accommodationId);
    if (acc == null) return false;
    acc.updateStatus('verified');
    return true;
  }

  bool removeAccommodation({required Owner owner, required int accommodationId}) {
    final acc = findById(accommodationId);
    if (acc == null) return false;
    return accommodations.remove(acc);
  }

  void removeUser(int userId) => users.removeWhere((u) => u.userId == userId);

  void registerUser(User u) => users.add(u);
}

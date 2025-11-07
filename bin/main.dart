import 'package:boardzone/models/student.dart';
import 'package:boardzone/models/owner.dart';
import 'package:boardzone/models/admin.dart';
import 'package:boardzone/services/repository.dart';

void main() {
  final repo = AccommodationRepository();

  // create users
  final owner = Owner(
    userId: 100,
    ownerId: 1,
    name: 'Olivia',
    email: 'olivia@example.com',
    password: 'pass123',
    contactInfo: '+123456',
  );
  final student = Student(
    userId: 101,
    studentId: 1,
    name: 'Sam',
    email: 'sam@example.com',
    password: 'pass123',
    university: 'UniX',
    faculty: 'Engineering',
  );
  final admin = Admin(
    userId: 102,
    adminId: 1,
    name: 'Admin',
    email: 'admin@example.com',
    password: 'adminpass',
  );

  repo.registerUser(owner);
  repo.registerUser(student);
  repo.registerUser(admin);

  // owner adds listing
  final acc = owner.addListing(repo,
      title: 'Cozy room near campus',
      location: 'Colombo',
      price: 25000.0,
      type: 'Single room',
      description: 'Close to bus stop');
  print('New listing: ${acc.viewDetails()}');

  // student searches
  final results = student.searchAccommodation(repo, location: 'Colombo');
  print('Search results:');
  for (final r in results) {
    print('  - ${r.viewDetails()}');
  }

  // book
  final booking = student.bookAccommodation(
      repo, acc.accommodationId, DateTime(2025, 10, 1), DateTime(2025, 10, 31));
  print('Booking result: $booking');

  // student leaves review
  final review =
      student.leaveReview(repo, acc.accommodationId, 5, 'Great place!');
  print('Review added: $review');

  // admin verifies listing
  final verified = admin.verifyListing(repo, acc.accommodationId);
  print('Listing verified: $verified');

}


import 'user.dart';
import '../services/repository.dart';
import 'enums.dart';

class Admin extends User {
  final int adminId;

  Admin({
    required super.userId,
    required this.adminId,
    required super.name,
    required super.email,
    required super.password,
  }) : super(
          role: Role.Admin,
        );

  bool verifyListing(AccommodationRepository repo, int accommodationId) =>
      repo.verifyAccommodation(accommodationId);

  void removeUser(AccommodationRepository repo, int userId) =>
      repo.removeUser(userId);

  void manageReports() {
    print('Admin $name is managing reports (not implemented in this demo).');
  }
  @override
  String toString() => 'Admin($adminId): $name <$email>';
}

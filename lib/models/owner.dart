import 'user.dart';
import 'accommodation.dart';
import '../services/repository.dart';
import 'enums.dart';

class Owner extends User {
  final int ownerId;
  String contactInfo;
  List<int> myListings = [];

  Owner({
    required super.userId,
    required this.ownerId,
    required super.name,
    required super.email,
    required super.password,
    required this.contactInfo,
  }) : super(
          role: Role.Owner,
        );

  Accommodation addListing(AccommodationRepository repo,
      {required String title,
      required String location,
      required double price,
      required String type,
      String description = ''}) {
    final acc = repo.addAccommodation(
        ownerUserId: userId,
        title: title,
        location: location,
        price: price,
        type: type,
        description: description);
    myListings.add(acc.accommodationId);
    return acc;
  }

  void updateListing(AccommodationRepository repo, int accommodationId,
      {String? title,
      String? location,
      double? price,
      String? type,
      String? description,
      String? status}) {
    repo.updateAccommodation(
        owner: this,
        accommodationId: accommodationId,
        title: title,
        location: location,
        price: price,
        type: type,
        description: description,
        status: status);
  }

  void removeListing(AccommodationRepository repo, int accommodationId) {
    repo.removeAccommodation(owner: this, accommodationId: accommodationId);
    myListings.remove(accommodationId);
  }
   @override
  String toString() => 'Owner($ownerId): $name <$email> contact:$contactInfo';
}

class Accommodation {
  final int accommodationId;
  String title;
  String location;
  double price;
  String type;
  String status;
  String description;

  Accommodation({
    required this.accommodationId,
    required this.title,
    required this.location,
    required this.price,
    required this.type,
    this.status = 'available',
    this.description='',
  });
  void updateStatus(String newStatus) => status=newStatus;

  String viewDetails()=>
    'Accommodation($accommodationId): $title [$type] at $location -\$${price.toStringAsFixed(2)} ($status)';
  @override
  String toString() => 'Accommodation($accommodationId): $title at $location';

}
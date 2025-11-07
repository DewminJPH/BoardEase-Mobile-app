import 'package:boardzone/models/accommodation.dart';
import 'package:boardzone/models/enums.dart';
import 'package:boardzone/models/student.dart';


class Booking {
  final int bookingId;
  final Accommodation accommodation;
  final Student student;
  DateTime startDate;
  DateTime endDate;
  BookingStatus status;
  PaymentStatus paymentStatus;

  Booking({
    required this.bookingId,
    required this.accommodation,
    required this.student,
    required this.startDate,
    required this.endDate,
    this.status = BookingStatus.pending,
    this.paymentStatus = PaymentStatus.unpaid,
  });

  void confirmBooking() {
    if (status == BookingStatus.pending) status = BookingStatus.confirmed;
  }

  void cancelBooking() => status = BookingStatus.canceled;

  @override
  String toString() =>
      'Booking($bookingId) acc:$accommodation student:$student from:$startDate to:$endDate status:$status payment:$paymentStatus';

}
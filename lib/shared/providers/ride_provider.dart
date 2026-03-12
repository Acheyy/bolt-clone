import 'package:flutter/foundation.dart';
import '../../data/models/driver.dart';
import '../../data/models/place.dart';
import '../../data/models/ride.dart';
import '../../data/models/ride_category.dart';
import '../../data/models/payment_method.dart';
import '../../data/mock/mock_drivers.dart';
import '../../data/mock/mock_payment.dart';
import '../../data/mock/mock_ride_categories.dart';

class RideProvider extends ChangeNotifier {
  Place? _pickup;
  Place? _destination;
  RideCategory? _selectedCategory;
  PaymentMethod _paymentMethod = MockPayment.defaultMethod;
  RideStatus _rideStatus = RideStatus.searching;
  Driver? _assignedDriver;
  int _driverRating = 0;
  double _tipAmount = 0;

  Place? get pickup => _pickup;
  Place? get destination => _destination;
  RideCategory? get selectedCategory => _selectedCategory;
  PaymentMethod get paymentMethod => _paymentMethod;
  RideStatus get rideStatus => _rideStatus;
  Driver? get assignedDriver => _assignedDriver;
  int get driverRating => _driverRating;
  double get tipAmount => _tipAmount;
  bool get hasRoute => _pickup != null && _destination != null;

  void setPickup(Place place) {
    _pickup = place;
    notifyListeners();
  }

  void setDestination(Place place) {
    _destination = place;
    _selectedCategory = MockRideCategories.all.first;
    notifyListeners();
  }

  void selectCategory(RideCategory category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setPaymentMethod(PaymentMethod method) {
    _paymentMethod = method;
    notifyListeners();
  }

  void confirmRide() {
    _rideStatus = RideStatus.searching;
    _assignedDriver = MockDrivers.random;
    notifyListeners();
  }

  void driverAssigned() {
    _rideStatus = RideStatus.driverAssigned;
    notifyListeners();
  }

  void driverArrived() {
    _rideStatus = RideStatus.driverArrived;
    notifyListeners();
  }

  void startRide() {
    _rideStatus = RideStatus.inProgress;
    notifyListeners();
  }

  void completeRide() {
    _rideStatus = RideStatus.completed;
    notifyListeners();
  }

  void setDriverRating(int rating) {
    _driverRating = rating;
    notifyListeners();
  }

  void setTip(double amount) {
    _tipAmount = amount;
    notifyListeners();
  }

  void cancelRide() {
    _rideStatus = RideStatus.cancelled;
    notifyListeners();
  }

  void reset() {
    _pickup = null;
    _destination = null;
    _selectedCategory = null;
    _rideStatus = RideStatus.searching;
    _assignedDriver = null;
    _driverRating = 0;
    _tipAmount = 0;
    notifyListeners();
  }
}

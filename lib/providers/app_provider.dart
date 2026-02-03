import 'package:flutter/material.dart';
import '../models/car.dart';
import '../models/user.dart';

class AppProvider with ChangeNotifier {
  // Mock Current User
  User? _currentUser;
  
  User? get currentUser => _currentUser;

  // Mock Data
  final List<Car> _cars = [
    Car(
      id: '1',
      make: 'Honda',
      model: 'City VX NAVI A/T',
      year: 2019,
      price: 650000, // Estimated total, UI shows downpayment
      downPayment: 119000,
      mileage: '40k',
      location: 'Las Pinas City',
      imageUrl: 'assets/images/honda_city.png', // Placeholder
      color: 'Silver',
    ),
    Car(
      id: '2',
      make: 'Nissan',
      model: 'Almera',
      year: 2018,
      price: 450000,
      downPayment: 89000,
      mileage: '55k',
      location: 'Binan Laguna',
      imageUrl: 'assets/images/nissan_almera.png', // Placeholder
      color: 'Red',
    ),
  ];

  List<Car> get cars => _cars;
  
  // Get cars filtered by search
  List<Car> searchCars(String query) {
    if (query.isEmpty) return _cars;
    return _cars.where((car) => 
      car.make.toLowerCase().contains(query.toLowerCase()) || 
      car.model.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  // Auth Methods
  void login(String email, String password) {
    // Mock Login Logic
    if (email.contains('admin') || email.contains('alpa')) {
      _currentUser = User(
        id: 'admin1',
        name: 'Alpa 96 Car Trading',
        email: email,
        phone: '09451779617',
        address: 'Brgy. Langkiwa Binan Laguna',
        role: UserRole.seller,
      );
    } else {
      _currentUser = User(
        id: 'user1',
        name: 'Mark Joshua Punzalan',
        email: email,
        phone: '09451779617',
        address: 'Brgy. Langkiwa Binan Laguna',
        role: UserRole.client,
      );
    }
    notifyListeners();
  }

  void loginAsGuest() {
    _currentUser = User(
      id: 'guest',
      name: 'Guest User',
      email: '',
      phone: '',
      address: '',
      role: UserRole.guest,
    );
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  // Seller Methods
  void addCar(Car car) {
    _cars.add(car);
    notifyListeners();
  }

  void markAsSold(String id) {
    final index = _cars.indexWhere((c) => c.id == id);
    if (index != -1) {
      _cars[index].isSold = true;
      notifyListeners();
    }
  }
}

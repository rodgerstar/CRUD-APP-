import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/vehicle.dart';

class VehicleViewModel with ChangeNotifier {
  List<Vehicle> _vehicles = [];

  List<Vehicle> get vehicles => _vehicles;
  int get totalVehicles => _vehicles.length;

  Future<void> loadVehicles() async {
    final prefs = await SharedPreferences.getInstance();
    final vehicleList = prefs.getStringList('vehicles') ?? [];
    _vehicles = vehicleList.map((v) {
      final parts = v.split('|');
      return Vehicle(
        id: parts[0],
        vehicleRegNo: parts[1],
        ownerName: parts[2],
        passengerCapacity: int.parse(parts[3]),
        status: parts[4] == 'true',
      );
    }).toList();
    notifyListeners();
  }

  Future<void> addVehicle(Vehicle vehicle) async {
    _vehicles.add(vehicle);
    final prefs = await SharedPreferences.getInstance();
    final vehicleList = _vehicles
        .map((v) => '${v.id}|${v.vehicleRegNo}|${v.ownerName}|${v.passengerCapacity}|${v.status}')
        .toList();
    await prefs.setStringList('vehicles', vehicleList);
    notifyListeners();
  }
}
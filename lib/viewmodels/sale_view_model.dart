import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/sale.dart';

class SaleViewModel with ChangeNotifier {
  List<Sale> _sales = [];

  List<Sale> get sales => _sales;
  double get totalSales => _sales.fold(0, (sum, sale) => sum + sale.amount);

  Future<void> loadSales() async {
    final prefs = await SharedPreferences.getInstance();
    final saleList = prefs.getStringList('sales') ?? [];
    _sales = saleList.map((s) {
      final parts = s.split('|');
      return Sale(
        id: parts[0],
        itemId: parts[1],
        quantity: int.parse(parts[2]),
        amount: double.parse(parts[3]),
        date: DateTime.parse(parts[4]),
      );
    }).toList();
    notifyListeners();
  }

  Future<void> addSale(Sale sale) async {
    _sales.add(sale);
    final prefs = await SharedPreferences.getInstance();
    final saleList = _sales
        .map((s) => '${s.id}|${s.itemId}|${s.quantity}|${s.amount}|${s.date.toIso8601String()}')
        .toList();
    await prefs.setStringList('sales', saleList);
    notifyListeners();
  }
}
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/bill.dart';
import '../database/database_helper.dart';

class BillProvider extends ChangeNotifier {
  List<Bill> _bills = [];
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final Uuid _uuid = const Uuid();

  List<Bill> get bills => _bills;

  BillProvider() {
    loadBills();
  }

  Future<void> loadBills() async {
    _bills = await _dbHelper.getBills();
    notifyListeners();
  }

  Future<void> addBill(Bill bill) async {
    final newBill = bill.copyWith(id: _uuid.v4());
    await _dbHelper.insertBill(newBill);
    await loadBills();
  }

  Future<void> updateBill(Bill bill) async {
    await _dbHelper.updateBill(bill);
    await loadBills();
  }

  Future<void> deleteBill(String id) async {
    await _dbHelper.deleteBill(id);
    await loadBills();
  }

  Future<void> markAsPaid(String id, bool isPaid) async {
    final bill = _bills.firstWhere((b) => b.id == id);
    final updatedBill = bill.copyWith(isPaid: isPaid);
    await updateBill(updatedBill);
  }

  List<Bill> getUpcomingBills() {
    final now = DateTime.now();
    return _bills.where((b) {
      return !b.isPaid && b.dueDate.isAfter(now);
    }).toList();
  }

  List<Bill> getOverdueBills() {
    final now = DateTime.now();
    return _bills.where((b) {
      return !b.isPaid && b.dueDate.isBefore(now);
    }).toList();
  }
}

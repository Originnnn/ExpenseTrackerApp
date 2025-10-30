import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/expense.dart';
import '../services/hive_service.dart';

class ExpenseProvider with ChangeNotifier {
  List<Expense> _expenses = [];
  final Uuid _uuid = const Uuid();

  List<Expense> get expenses => _expenses;

  // Load expenses from Hive
  Future<void> loadExpenses() async {
    _expenses = HiveService.getAllExpenses();

    // Add sample data if no expenses exist
    if (_expenses.isEmpty) {
      await _addSampleData();
    }

    notifyListeners();
  }

  // Add sample data for demonstration
  Future<void> _addSampleData() async {
    final now = DateTime.now();
    final sampleExpenses = [
      Expense(
        id: _uuid.v4(),
        name: 'Coffee',
        amount: 4.50,
        date: now.subtract(const Duration(days: 1)),
      ),
      Expense(
        id: _uuid.v4(),
        name: 'Lunch',
        amount: 12.99,
        date: now.subtract(const Duration(days: 1)),
      ),
      Expense(
        id: _uuid.v4(),
        name: 'Bus Ticket',
        amount: 2.75,
        date: now.subtract(const Duration(days: 2)),
      ),
      Expense(
        id: _uuid.v4(),
        name: 'Groceries',
        amount: 45.30,
        date: now.subtract(const Duration(days: 3)),
      ),
      Expense(
        id: _uuid.v4(),
        name: 'Movie Tickets',
        amount: 28.00,
        date: now.subtract(const Duration(days: 4)),
      ),
      Expense(
        id: _uuid.v4(),
        name: 'Gas',
        amount: 35.50,
        date: now.subtract(const Duration(days: 5)),
      ),
      Expense(
        id: _uuid.v4(),
        name: 'Dinner',
        amount: 22.45,
        date: now.subtract(const Duration(days: 6)),
      ),
    ];

    for (final expense in sampleExpenses) {
      await HiveService.addExpense(expense);
      _expenses.add(expense);
    }
  }

  // Add a new expense
  Future<void> addExpense(String name, double amount, DateTime date) async {
    final expense = Expense(
      id: _uuid.v4(),
      name: name,
      amount: amount,
      date: date,
    );

    await HiveService.addExpense(expense);
    _expenses.add(expense);
    notifyListeners();
  }

  // Update an existing expense
  Future<void> updateExpense(Expense updatedExpense) async {
    final index = _expenses.indexWhere((expense) => expense.id == updatedExpense.id);
    if (index != -1) {
      await HiveService.updateExpense(updatedExpense);
      _expenses[index] = updatedExpense;
      notifyListeners();
    }
  }

  // Delete an expense
  Future<void> deleteExpense(String id) async {
    await HiveService.deleteExpense(id);
    _expenses.removeWhere((expense) => expense.id == id);
    notifyListeners();
  }

  // Get total expenses
  double get totalExpenses {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Get expenses for today
  List<Expense> get todayExpenses {
    final now = DateTime.now();
    return _expenses.where((expense) =>
        expense.date.year == now.year &&
        expense.date.month == now.month &&
        expense.date.day == now.day).toList();
  }

  // Get expenses for this week
  List<Expense> get thisWeekExpenses {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return _expenses.where((expense) =>
        expense.date.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
        expense.date.isBefore(endOfWeek.add(const Duration(days: 1)))).toList();
  }
}
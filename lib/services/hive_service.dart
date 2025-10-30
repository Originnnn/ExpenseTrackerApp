import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/expense.dart';

class HiveService {
  static const String _expenseBoxName = 'expenses';
  static const String _expensesKey = 'expenses_list';

  static Box<Expense>? _expenseBox;
  static SharedPreferences? _prefs;

  // Initialize storage based on platform
  static Future<void> init() async {
    if (kIsWeb) {
      // Use SharedPreferences for web
      _prefs = await SharedPreferences.getInstance();
    } else {
      // Use Hive for mobile/desktop
      final appDocumentDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocumentDir.path);
      Hive.registerAdapter(ExpenseAdapter());
      _expenseBox = await Hive.openBox<Expense>(_expenseBoxName);
    }
  }

  // Get all expenses
  static List<Expense> getAllExpenses() {
    if (kIsWeb) {
      // Load from SharedPreferences
      final expensesJson = _prefs?.getStringList(_expensesKey) ?? [];
      return expensesJson.map((json) => Expense.fromJson(jsonDecode(json))).toList();
    } else {
      // Load from Hive
      return _expenseBox?.values.toList() ?? [];
    }
  }

  // Add a new expense
  static Future<void> addExpense(Expense expense) async {
    if (kIsWeb) {
      // Save to SharedPreferences
      final expenses = getAllExpenses();
      expenses.add(expense);
      final expensesJson = expenses.map((e) => jsonEncode(e.toJson())).toList();
      await _prefs?.setStringList(_expensesKey, expensesJson);
    } else {
      // Save to Hive
      await _expenseBox?.put(expense.id, expense);
    }
  }

  // Update an existing expense
  static Future<void> updateExpense(Expense expense) async {
    if (kIsWeb) {
      // Update in SharedPreferences
      final expenses = getAllExpenses();
      final index = expenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        expenses[index] = expense;
        final expensesJson = expenses.map((e) => jsonEncode(e.toJson())).toList();
        await _prefs?.setStringList(_expensesKey, expensesJson);
      }
    } else {
      // Update in Hive
      await expense.save();
    }
  }

  // Delete an expense
  static Future<void> deleteExpense(String id) async {
    if (kIsWeb) {
      // Delete from SharedPreferences
      final expenses = getAllExpenses();
      expenses.removeWhere((e) => e.id == id);
      final expensesJson = expenses.map((e) => jsonEncode(e.toJson())).toList();
      await _prefs?.setStringList(_expensesKey, expensesJson);
    } else {
      // Delete from Hive
      await _expenseBox?.delete(id);
    }
  }

  // Get expenses for a specific date
  static List<Expense> getExpensesByDate(DateTime date) {
    return getAllExpenses().where((expense) =>
        expense.date.year == date.year &&
        expense.date.month == date.month &&
        expense.date.day == date.day).toList();
  }

  // Get total expenses for a specific period
  static double getTotalExpensesForPeriod(DateTime startDate, DateTime endDate) {
    return getAllExpenses().where((expense) =>
        expense.date.isAfter(startDate.subtract(const Duration(days: 1))) &&
        expense.date.isBefore(endDate.add(const Duration(days: 1)))).fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Close the box when app is disposed (only for Hive)
  static Future<void> close() async {
    if (!kIsWeb) {
      await _expenseBox?.close();
    }
  }
}
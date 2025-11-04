import 'dart:convert';

import 'package:expense_tracker/models/category_tracker.dart' show Category;
import 'package:expense_tracker/models/expense_tracker.dart';
import 'package:expense_tracker/models/tag_tracker.dart' show Tag;
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

class ExpenseProvider extends ChangeNotifier {
  final LocalStorage storage;
  List<Expense> _expenses = [];
  List<Category> _categorys = [];
  List<Tag> _tags = [];

  List<Expense> get expenses => _expenses;
  List<Category> get categories => _categorys;
  List<Tag> get tags => _tags;
  ExpenseProvider(this.storage);

  Future<void> init() async {
    await _loadExpensesFromStorage();
    await _loadCategoryfromStorage();
    await _loadTagsfromStorage();
  }

  Future<void> _loadExpensesFromStorage() async {
    final items = storage.getItem('expenses');
    if (items != null) {
      _expenses = (items as List)
          .map((item) => Expense.fromJson(item))
          .toList();
    }
    notifyListeners();
  }
  Future<void> _loadCategoryfromStorage() async {
    final items = storage.getItem('categories');
    if (items != null) {
      _expenses = (items as List)
          .map((item) => Expense.fromJson(item))
          .toList();
    }
    notifyListeners();
  }

  Future<void> _loadTagsfromStorage() async {
    final items = storage.getItem('tags');
    if (items != null) {
      _expenses = (items as List)
          .map((item) => Expense.fromJson(item))
          .toList();
    }
    notifyListeners();
  }

  Future<void> _saveExpensesToStorage() async {
    storage.setItem(
      'expenses',
      jsonEncode(_expenses.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> _saveCategoriestoStorage() async {
    storage.setItem(
      'categories',
      jsonEncode(_expenses.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> _saveTagstoStorage() async {
    storage.setItem(
      'tags',
      jsonEncode(_expenses.map((e) => e.toJson()).toList()),
    );
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    _saveExpensesToStorage();
    notifyListeners();
  }
  void addcategory(Category category) {
    _categorys.add(category);
    _saveCategoriestoStorage();
    notifyListeners();
  }
  void addtag(Tag tag) {
    _tags.add(tag);
    _saveTagstoStorage();
    notifyListeners();
  }

  void addOrUpdateExpense(Expense expense) {
    int index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      _expenses[index] = expense;
    } else {
      _expenses.add(expense);
    }
    _saveExpensesToStorage();
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere((expense) => expense.id == id);
    _saveExpensesToStorage();
    notifyListeners();
  }
  void removeCategories(String id) {
    _categorys.removeWhere((cat) => cat.id == id);
    _saveCategoriestoStorage();
    notifyListeners();
  }

  void removetags(String id) {
    _tags.removeWhere((t) => t.id == id);
    _saveTagstoStorage();
    notifyListeners();
  }
}

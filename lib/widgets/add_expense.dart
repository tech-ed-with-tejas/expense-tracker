import 'package:expense_tracker/models/tag_tracker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/expense_tracker.dart';
import '../provider/expense_provider.dart';

class AddExpenseScreen extends StatefulWidget {
  @override
  _AddExpenseScreenState createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _categoryIdController = TextEditingController();
  final TextEditingController _payeeController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  String _selectedCategory = '';
  String _selectedTag = '';

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = picked.toLocal().toString().split(' ')[0];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final expenseProvider = Provider.of<ExpenseProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              // 💰 Amount
              _buildInputContainer(
                child: TextField(
                  controller: _amountController,
                  decoration: const InputDecoration(
                    labelText: 'Amount',
                    border: InputBorder.none,
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(height: 10),

              // 📂 Category Dropdown
              _buildInputContainer(
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedCategory.isEmpty ? null : _selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: InputBorder.none,
                  ),
                  hint: const Text('Select Category'),
                  items: expenseProvider.categories.isEmpty
                      ? [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('No categories available'),
                          )
                        ]
                      : expenseProvider.categories.map((category) {
                          return DropdownMenuItem<String>(
                            value: category.name,
                            child: Text(category.name),
                          );
                        }).toList(),
                  onChanged: (String? value) {
                    setState(() {
                      _selectedCategory = value ?? '';
                      _categoryIdController.text = value ?? '';
                    });
                  },
                ),
              ),
              const SizedBox(height: 10),

              // 👤 Payee
              _buildInputContainer(
                child: TextField(
                  controller: _payeeController,
                  decoration: const InputDecoration(
                    labelText: 'Payee',
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // 📝 Note
              _buildInputContainer(
                child: TextField(
                  controller: _noteController,
                  decoration: const InputDecoration(
                    labelText: 'Note',
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // 📅 Date Picker
              _buildInputContainer(
                child: InkWell(
                  onTap: () => _selectDate(context),
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Date',
                      border: InputBorder.none,
                    ),
                    child: Text(
                      _dateController.text.isEmpty
                          ? 'Select Date'
                          : _dateController.text,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // 🏷️ Tag Dropdown
              _buildInputContainer(
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedTag.isEmpty ? null : _selectedTag,
                  decoration: const InputDecoration(
                    labelText: 'Tag',
                    border: InputBorder.none,
                  ),
                  hint: const Text('Select Tag'),
                  items: expenseProvider.tags.isEmpty
                      ? [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('No tags available'),
                          )
                        ]
                      : expenseProvider.tags.map((tag) {
                          return DropdownMenuItem<String>(
                            value: tag.name,
                            child: Text(tag.name),
                          );
                        }).toList(),
                  onChanged: (String? value) {
                    setState(() {
                      _selectedTag = value ?? '';
                      _tagController.text = value ?? '';
                    });
                  },
                ),
              ),
              const SizedBox(height: 20),

              // 💾 Save Button
              ElevatedButton(
                onPressed: () => _saveExpense(context),
                child: const Text('Save Expense'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputContainer({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: child,
    );
  }

  void _saveExpense(BuildContext context) {
    if (_amountController.text.isEmpty || _selectedCategory.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    final expense = Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: double.tryParse(_amountController.text) ?? 0.0,
      categoryId: _categoryIdController.text,
      payee: _payeeController.text,
      note: _noteController.text,
      date: _selectedDate,
      tag: _tagController.text,
    );

    Provider.of<ExpenseProvider>(context, listen: false).addExpense(expense);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _categoryIdController.dispose();
    _payeeController.dispose();
    _noteController.dispose();
    _dateController.dispose();
    _tagController.dispose();
    super.dispose();
  }
}
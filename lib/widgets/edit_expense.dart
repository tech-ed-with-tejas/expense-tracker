import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/expense_tracker.dart';
import '../provider/expense_provider.dart';

class EditExpenseScreen extends StatefulWidget {
  final Expense expense;

  const EditExpenseScreen({Key? key, required this.expense}) : super(key: key);

  @override
  _EditExpenseScreenState createState() => _EditExpenseScreenState();
}

class _EditExpenseScreenState extends State<EditExpenseScreen> {
  late TextEditingController _amountController;
  late TextEditingController _categoryIdController;
  late TextEditingController _payeeController;
  late TextEditingController _noteController;
  late TextEditingController _dateController;
  late TextEditingController _tagController;

  late DateTime _selectedDate;
  late String _selectedCategory;
  late String _selectedTag;

  @override
  void initState() {
    super.initState();

    // Prefill controllers with existing expense data
    _amountController =
        TextEditingController(text: widget.expense.amount.toString());
    _categoryIdController =
        TextEditingController(text: widget.expense.categoryId);
    _payeeController = TextEditingController(text: widget.expense.payee);
    _noteController = TextEditingController(text: widget.expense.note);
    _dateController =
        TextEditingController(text: widget.expense.date.toLocal().toString().split(' ')[0]);
    _tagController = TextEditingController(text: widget.expense.tag);

    _selectedDate = widget.expense.date;
    _selectedCategory = widget.expense.categoryId;
    _selectedTag = widget.expense.tag;
  }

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
      appBar: AppBar(title: const Text('Edit Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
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

              // Category Dropdown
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

              // Payee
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

              // Note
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

              // Date Picker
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

              // Tag Dropdown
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

              ElevatedButton(
                onPressed: () => _updateExpense(context),
                child: const Text('Update Expense'),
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

  void _updateExpense(BuildContext context) {
    if (_amountController.text.isEmpty || _selectedCategory.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    final updatedExpense = Expense(
      id: widget.expense.id, // Keep same ID
      amount: double.tryParse(_amountController.text) ?? 0.0,
      categoryId: _categoryIdController.text,
      payee: _payeeController.text,
      note: _noteController.text,
      date: _selectedDate,
      tag: _tagController.text,
    );

    Provider.of<ExpenseProvider>(context, listen: false)
        .addOrUpdateExpense(updatedExpense);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Expense updated successfully!')),
    );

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
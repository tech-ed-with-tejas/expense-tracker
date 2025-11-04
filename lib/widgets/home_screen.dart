import 'package:expense_tracker/provider/expense_provider.dart';
import 'package:expense_tracker/widgets/add_expense.dart';
import 'package:expense_tracker/widgets/app_bar.dart' show MyDrawer;
import 'package:expense_tracker/widgets/edit_expense.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final expenseProvider = Provider.of<ExpenseProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Expense Tracker'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'By Date'),
            Tab(text: 'By Category'),
          ],
        ),
      ),
      drawer: const MyDrawer(),

      body: TabBarView(
        controller: _tabController,
        children: [
          // --- Tab 1: By Date ---
          _buildExpenseList(expenseProvider),

          // --- Tab 2: By Category (grouped view placeholder) ---
          _buildCategoryView(expenseProvider),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  // 🧾 List of expenses by date
  Widget _buildExpenseList(ExpenseProvider provider) {
    final expenses = provider.expenses;

    if (expenses.isEmpty) {
      return const Center(
        child: Text(
          'Click the + button to record expenses.',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final expense = expenses[index];
        return Card(
          color: Colors.purple.shade50,
          elevation: 1,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            title: Text(
              '${expense.payee} - \$${expense.amount.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${_formatDate(expense.date)}  •  Category: ${expense.categoryId}',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditExpenseScreen(expense: expense),
                ),
              );
            },
          ),
        );
      },
    );
  }

  // 📊 Grouped by Category tab (optional placeholder)
  Widget _buildCategoryView(ExpenseProvider provider) {
    final grouped = <String, double>{};
    for (var e in provider.expenses) {
      grouped[e.categoryId] = (grouped[e.categoryId] ?? 0) + e.amount;
    }

    if (grouped.isEmpty) {
      return const Center(
        child: Text(
          'No expenses yet. Add some to see category insights.',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(12),
      children: grouped.entries.map((entry) {
        return Card(
          color: Colors.purple.shade50,
          child: ListTile(
            title: Text(entry.key),
            trailing: Text(
              '\$${entry.value.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        );
      }).toList(),
    );
  }

  String _formatDate(DateTime date) {
    return "${_monthName(date.month)} ${date.day}, ${date.year}";
  }

  String _monthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
}
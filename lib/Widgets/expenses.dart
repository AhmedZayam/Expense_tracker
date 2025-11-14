import 'package:expense_tracker/Widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/Widgets/new_expense.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense.dart';

//Widget Class
class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

//State Class
class _ExpensesState extends State<Expenses> {
  /*this list is of type "Expense" because 
  Expense is the name of the class. it is used as 
  a type for the list of data*/

  /*this list is connected with Expense class */

  final List<Expense> _registeredExpenses = [
    Expense(
      title: 'coffee',
      amount: 250,
      date: DateTime.now(),
      category: Category.food,
    ),

    Expense(
      title: 'petrol',
      amount: 1200,
      date: DateTime.now(),
      category: Category.transport,
    ),
  ];

//function to add new expense
  void _addExpense() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return const NewExpense();
      },
    );
  }
// the appbar and body of the scaffold
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: _addExpense, icon: Icon(Icons.add))],
        title: const Text('Expense Tracker'),
        backgroundColor: Colors.grey[100],
      ),

      body: Column(
        children: [
          Expanded(child: ExpensesList(expenses: _registeredExpenses)),
        ],
      ),
    );
  }
}

import 'package:expense_tracker/expenses_list.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text('Hello Expense Tracker!'),
          Expanded(child: ExpensesList(expenses: _registeredExpenses)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:w10/model/expense.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  final List<Expense> _allExpenses = [
    Expense(
      title: "Cinema",
      amount: 15.50,
      date: DateTime.now(),
      category: Category.leisure,
    ),
    Expense(
      title: "Lunch",
      amount: 12.75,
      date: DateTime.now(),
      category: Category.food,
    ),
    Expense(
      title: "Guitar Strings",
      amount: 24.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: "Bus Ticket",
      amount: 3.0,
      date: DateTime.now(),
      category: Category.travel,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ronan-The-Best Expenses App"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Container(
        padding: EdgeInsets.all(20.0),
        color: Colors.blue[200],
        child: ListView.builder(
          itemCount: _allExpenses.length,
          itemBuilder: (context, index) {
            // Return ExpenseCard
            return ExpenseCard(expense: _allExpenses[index]);
          },
        ),
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  final Expense expense;

  const ExpenseCard({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(expense.title), Text("\$${expense.amount}")],
        ),
      ),
    );
  }
}

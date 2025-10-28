import 'package:expense_tracker_two/expenses_list.dart';
import 'package:expense_tracker_two/models/expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Expense Tracker',
          style: TextStyle(
            color: Colors.white, // couleur du texte du titre
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.purple, // couleur de fond de l’appbar
        elevation: 4, // légère ombre
        actions: [
          IconButton(
            onPressed: (){},
             icon: Icon(Icons.add),
             ),
        ],
        titleTextStyle: TextStyle(
        ),
      ),
      //backgroundColor: const Color.fromARGB(255, 33, 82, 243),
      body: ExpenseList(),
    );
  }
}

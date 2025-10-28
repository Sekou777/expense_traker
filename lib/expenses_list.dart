
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker_two/models/expense.dart';

class ExpenseList extends StatelessWidget {
   ExpenseList ({super.key});

  final List<Expense> _registedExpense = [
    Expense(
      title: "shoes",
      price: 10000,
      date: DateTime.now(),
      categorie: Categorie.loisir,
    ),
    Expense(
      title: "working good",
      price: 65000,
      date: DateTime.now(),
      categorie: Categorie.travail,
    ),
    Expense(
      title: "burger",
      price: 8000,
      date: DateTime.now(),
      categorie: Categorie.alimentation,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("The chart"),
        Expanded(
          child: ListView.builder(
            
            itemCount: _registedExpense.length,
            itemBuilder: (ctx, index) {
              final exp = _registedExpense[index];
              final categorie = exp.categorie;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      Text(exp.title),
                      SizedBox(height: 4,),
                      Row(
                        children: [
                          Text('${exp.price} F'),
                          const Spacer(),
                          Row(
                            children: [
                              Text(categoryIcon(categorie)),
                              SizedBox(width: 10,),
                              Text(exp.formattedDate),
                            ],
                          ),

                        ],
                      )
                    ],
                  ),
                ),
               // subtitle: Text('${exp.date.toLocal()}'),
               // trailing: Text('\F${exp.price}'),
              );
            },
          ),
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:expense_tracker_two/models/expense.dart';
import 'package:expense_tracker_two/expenses_list.dart';

class AddExpensesForm extends StatefulWidget {
  const AddExpensesForm({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;

  @override
  State<AddExpensesForm> createState() => _AddExpensesFormState();
}

class _AddExpensesFormState extends State<AddExpensesForm> {
  final _titleController = TextEditingController();
  final _montantController = TextEditingController();
  DateTime? _selectedDate;
  Categorie? _selectedCategorie;

  @override
  void dispose() {
    _titleController.dispose();
    _montantController.dispose();
    super.dispose();
  }

  void _openDatePicker() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 1, now.month, now.day),
      lastDate: now,
      initialDate: now,
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  void _submitDataForm() {
    final enteredMontant = int.tryParse(_montantController.text);
    final montantIsInvalid = enteredMontant == null || enteredMontant <= 99;

    if (_titleController.text.trim().isEmpty ||
        montantIsInvalid ||
        _selectedDate == null ||
        _selectedCategorie == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Erreur d'enregistrement"),
          content: Text(
            "Veuillez remplir tous les champs correctement.Nb: Montant >= 100 Fcfa,Titre, Categorie et Date obligatoire !",
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Ok")),
          ],
        ),
      );
      return;
    }
    widget.onAddExpense(
      Expense(
        title: _titleController.text,
        price: enteredMontant,
        date: _selectedDate!,
        categorie: _selectedCategorie!,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16,48,16,16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: const InputDecoration(labelText: "Titre"),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _montantController,
                  maxLength: 10,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: "Montant",
                    suffixText: "Fcfa",
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      _selectedDate == null
                          ? "Sélectionner une date..."
                          : formatter.format(_selectedDate!),
                    ),
                    IconButton(
                      onPressed: _openDatePicker,
                      icon: const Icon(Icons.calendar_month_outlined),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              DropdownButton(
                value: _selectedCategorie,
                items: Categorie.values
                    .map(
                      (categorie) => DropdownMenuItem(
                        value: categorie,
                        child: Text(categorie.name.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    _selectedCategorie = value;
                  });
                },
              ),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Annuler"),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _submitDataForm,
                child: const Text("Enregistrer"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

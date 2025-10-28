import "package:flutter/material.dart";
import "package:uuid/uuid.dart";
import 'package:intl/intl.dart';

enum Categorie { loisir, epagne, alimentation, voyage, travail }

final formatter = DateFormat.yMd();

const uuid = Uuid();

String categoryIcon(Categorie categorie) {
  switch (categorie) {
    case Categorie.loisir:
      return '🎮';
    case Categorie.epagne:
      return '💰';
    case Categorie.alimentation:
      return '🍔';
    case Categorie.voyage:
      return '✈️';
    case Categorie.travail:
      return '💼';
  }
}

class Expense {
  Expense({
    required this.title,
    required this.price,
    required this.date,
    required this.categorie,
  }) : id = uuid.v4();

  final String id;
  final String title;
  final int price;
  final DateTime date;
  final Categorie categorie;

  String get formattedDate {
    return formatter.format(date);
  }
}

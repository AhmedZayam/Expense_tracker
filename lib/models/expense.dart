/*this is a custom class for building a data model. 
this model will be used as a blueprint for data gathering*/
//uuid package for generting unique IDs
import 'package:uuid/uuid.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

DateFormat dateFormat = DateFormat.yMd();
final uuid = Uuid();

enum Category {
  food,
  transport,
  housing,
  utilities,
  shopping,
  personal,
  health,
  subscriptions,
  leisure,
  education,
  savings,
  family,
  pets,
  charity,
  work,
  other,
}

const categoryIcons = {
  Category.food: Icons.restaurant,
  Category.transport: Icons.directions_car,
  Category.housing: Icons.home,
  Category.utilities: Icons.lightbulb,
  Category.shopping: Icons.shopping_bag,
  Category.personal: Icons.person,
  Category.health: Icons.health_and_safety,
  Category.subscriptions: Icons.subscriptions,
  Category.leisure: Icons.movie,
  Category.education: Icons.school,
  Category.savings: Icons.savings,
  Category.family: Icons.family_restroom,
  Category.pets: Icons.pets,
  Category.charity: Icons.volunteer_activism,
  Category.work: Icons.work,
  Category.other: Icons.category,
};

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid.v4();

  /*initilizer list can be used to initialize 
  properties with values that are not received 
  as constructor function arguments*/

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

/*a get function to format the date in the list */
  String get formattedDate {
    return dateFormat.format(date); 
  }
}

/*this is a custom class for building a data model. 
this model will be used as a blueprint for data gathering*/
//uuid package for generting unique IDs
import 'package:uuid/uuid.dart';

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
}

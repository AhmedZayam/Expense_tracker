import 'package:flutter/material.dart';

/*this file handles the UI for Adding the Expenses*/

class NewExpense extends StatefulWidget {
  const NewExpense({super.key});

  @override
  State<StatefulWidget> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense> {
  /*TEXT EDITING CONTROLLERS TO GET THE INPUT FROM THE TEXTFIELDS*/
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  /*AFTER USING TEXT EDITING CONTROLLERS, YOU HAVE TO TELL FLUTTER TO
  DELETE THE TEXT EDITING CONTROLLER WHEN WIDGET IS NOT IN USE ANYMORE.*/
  /*FOR THIS PURPOSE, THE SPECIALLY DESIGNED "DISPOSE" FUNCTION IS USED*/
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  /*Function to Open Calender for picking date when Calender Icon is pressed*/
  void _presentDatePicker() {
    final todayDate = DateTime.now();
    final firstDate = DateTime(
      todayDate.year - 1,
      todayDate.month,
      todayDate.day,
    );
    final lastDate = DateTime(
      todayDate.year + 1,
      todayDate.month,
      todayDate.day,
    );

    /*showDatePicker is built in flutter function to show the builtin calender*/
    showDatePicker(
      context: context,
      initialDate: todayDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            //text field for title
            controller: _titleController,
            maxLength: 50,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(label: Text('Title')),
          ),

          /*ROW WIDGET TO PLACE TWO TEXTFIELDS SIDE BY SIDE*/
          Row(
            children: [
              Expanded(
                child: TextField(
                  //text field for amount
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(label: Text('Amount')),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                /*INNER ROW WIDGET TO SELECT THE DATE FOR EXPENSE*/
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Date'),
                    IconButton(
                      onPressed: _presentDatePicker,
                      icon: Icon(Icons.calendar_month),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Row(
            children: [
              /*Button to cancel the expense adding UI*/
              TextButton(
                onPressed: () {
                  /*navigate back to previous screen*/
                  Navigator.pop(context);
                },
                child: Text('Cancel'),
              ),
              /*Button to save the expense adding UI*/
              ElevatedButton(
                onPressed: () {
                  print(_titleController.text);
                  print(_amountController.text);
                },
                child: Text('Save Expense'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

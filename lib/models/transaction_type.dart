import 'package:material_ui/material_ui.dart';

import 'transaction_kind.dart';

extension TransactionTypePresentation on TransactionType {
  String get label => switch (this) {
    TransactionType.expense => 'Expense',
    TransactionType.income => 'Income',
    TransactionType.savings => 'Savings',
  };

  Color get color => switch (this) {
    TransactionType.expense => Colors.red,
    TransactionType.income => Colors.green,
    TransactionType.savings => const Color(0xFF008577),
  };

  String get amountPrefix => switch (this) {
    TransactionType.expense => '-',
    TransactionType.income => '+',
    TransactionType.savings => '-',
  };

  String get descriptionHint => switch (this) {
    TransactionType.expense => 'e.g. Lunch, Shopping',
    TransactionType.income => 'e.g. Salary, Bonus',
    TransactionType.savings => 'e.g. Emergency fund, Holiday',
  };
}

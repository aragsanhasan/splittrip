import 'field_spec.dart';

const fields = <FieldSpec>[
  FieldSpec('what', 'Expense', FieldType.text),
  FieldSpec('payer', 'Paid by', FieldType.text),
  FieldSpec('amount', 'Amount', FieldType.number),
  FieldSpec('category', 'Category', FieldType.choice, ['food', 'transport', 'stay', 'fun']),
];

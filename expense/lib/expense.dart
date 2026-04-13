import 'dart:io';

void main() {
  List<String> expenseNames = [];
  List<double> amounts = [];

  print("=== Expense Tracker ===");

  while (true) {
    print("\nEnter expense name (or type 'exit' to stop): ");
    String? name = stdin.readLineSync();

    if (name == "exit") break;

    print("Enter amount: ");
    double amount = double.parse(stdin.readLineSync()!);

    expenseNames.add(name!);
    amounts.add(amount);
  }

  double total = 0;
  double highest = 0;
  String highestItem = "";

  for (int i = 0; i < amounts.length; i++) {
    total += amounts[i];

    if (amounts[i] > highest) {
      highest = amounts[i];
      highestItem = expenseNames[i];
    }
  }

  print("\n=== Expense Summary ===");
  print("Total Expense: ₹$total");
  print("Highest Expense: $highestItem (₹$highest)");
}
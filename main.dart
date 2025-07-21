import 'dart:io'; // Needed for reading user input


// This represents one dose entry
class Dose {
  String substance;       // What was taken (GHB, GBL, etc.)
  double amount;          // How much was taken (e.g., 2.5 ml)
  late DateTime timestamp;     // When it was taken

  // This creates a new dose and sets the time to now
  Dose(this.substance, this.amount) {
    timestamp = DateTime.now();  // Marks the exact time of taking
  }

  // This method shows all info about the dose
  void showInfo() {
    print("Substance: $substance");
    print("Amount: $amount ml");
    print("Taken at: $timestamp");
  }
}

// void main() {
  // Let's create a dose and see the result
  // Dose myDose = Dose("GHB", 1.8);  // A test dose
  // myDose.showInfo();               // Show what we just created }

void logNewDose(List<Dose> doseHistory) {
  stdout.write("Enter substance (e.g., GHB): ");
  String? substance = stdin.readLineSync();

  stdout.write("Enter amount in ml (e.g., 2.5): ");
  String? amountStr = stdin.readLineSync();
  double? amount = double.tryParse(amountStr ?? '');

  if (substance != null && amount != null) {
    Dose newDose = Dose(substance, amount);
    doseHistory.add(newDose);
    print("\n✅ New dose logged:");
    newDose.showInfo();
  } else {
    print("⚠️ Invalid input. Try again.");
  }
}


void main() {
  // Empty list of doses
  List<Dose> doseHistory = [];

  // Test doses
  doseHistory.add(Dose("GHB", 2.5));
  doseHistory.add(Dose("GBL", 1.8));
  doseHistory.add(Dose("GHB", 2.0));

  // Dose history
  print("Your Dose History:");
  for (Dose d in doseHistory) {
    d.showInfo();
    print("-----");
  }

  print("\nWould you like to log a new dose? (y/n): ");
  String? response = stdin.readLineSync();

  if (response?.toLowerCase() == 'y') {
    logNewDose(doseHistory);
  }


  // Calculate time since the last dose
  if (doseHistory.isNotEmpty) {
    Dose lastDose = doseHistory.last;
    Duration timeSinceLast = DateTime.now().difference(lastDose.timestamp);

    print("⏱ Time since last dose: ${timeSinceLast.inMinutes} minutes");

    // Show a warning if less than 120 minutes have passed
    if (timeSinceLast.inMinutes < 70) {
      print("⚠️ WARNING: It's too soon to redose! Wait longer.");
    } else {
      print("✅ You're past the safe window to redose.");
    }
  }
}

// Simulate user input for a new dose
print("Do you want to log a new dose? (yes/no)");
String? answer = stdin.readLineSync();

if (answer != null && answer.toLowerCase() == 'yes') {
  print("Enter substance (e.g., GHB, GBL):");
  String? substance = stdin.readLineSync();

  print("Enter amount (in ml):");
  String? amountStr = stdin.readLineSync();
  double? amount = double.tryParse(amountStr ?? "");

  if (substance != null && amount != null) {
    Dose newDose = Dose(substance, amount);
    doseHistory.add(newDose);
    print("✅ Dose logged successfully:");
    newDose.showInfo();
  } else {
    print("❌ Invalid input. Dose not logged.");
  }
} else {
  print("Okay, no new dose logged.");
}

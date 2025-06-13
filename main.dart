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
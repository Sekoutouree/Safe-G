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

void main() {
  // Let's create a dose and see the result
  Dose myDose = Dose("GHB", 2.5);  // A test dose
  myDose.showInfo();               // Show what we just created
}
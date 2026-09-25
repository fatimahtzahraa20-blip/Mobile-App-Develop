mixin NotificationMixin {
  void triggerVibration() {
    print("📳 [VIBRATION]: Target Completed!");
  }
}

// Tasbeeh Class
class Tasbeeh with NotificationMixin {
  // Private Properties
  String _dhikrName;
  int _counter;
  int _target;

  // Default Constructor
  Tasbeeh({required String name, int target = 33})
    : _dhikrName = name,
      _counter = 0,
      _target = target;

  // Named Constructor - SubhanAllah
  Tasbeeh.subhanAllah()
    : _dhikrName = "SubhanAllah",
      _counter = 0,
      _target = 33;

  // Named Constructor - Alhamdulillah
  Tasbeeh.alhamdulillah()
    : _dhikrName = "Alhamdulillah",
      _counter = 0,
      _target = 33;

  // Named Constructor - Allahu Akbar
  Tasbeeh.allahAkbar()
    : _dhikrName = "Allahu Akbar",
      _counter = 0,
      _target = 34;

  // Getters
  String get dhikrName => _dhikrName;

  int get counter => _counter;

  int get target => _target;

  // Check if Tasbeeh is completed
  bool get isCompleted => _counter == _target;

  // Increment Method
  void increment() {
    if (_counter < _target) {
      _counter++;

      print("$_dhikrName Count: $_counter");

      // Check target
      if (_counter == _target) {
        print("Target Reached for $_dhikrName!");

        // Call vibration method
        triggerVibration();
      }
    }
  }

  // Reset Method
  void reset() {
    _counter = 0;

    print("$_dhikrName has been reset.");
  }
}

// Main Function
void main() {
  // Creating SubhanAllah Tasbeeh
  Tasbeeh tasbeeh = Tasbeeh.subhanAllah();

  print("===== TASBEEH APP =====");

  print("Dhikr Name: ${tasbeeh.dhikrName}");
  print("Target: ${tasbeeh.target}");
  print("Starting Count: ${tasbeeh.counter}");

  print("-----------------------");

  // Automatically count from 1 to 33
  for (int i = 0; i < 33; i++) {
    tasbeeh.increment();
  }

  print("-----------------------");

  // Check completion
  print("Completed: ${tasbeeh.isCompleted}");

  // Reset Tasbeeh
  tasbeeh.reset();

  print("Count after Reset: ${tasbeeh.counter}");
}

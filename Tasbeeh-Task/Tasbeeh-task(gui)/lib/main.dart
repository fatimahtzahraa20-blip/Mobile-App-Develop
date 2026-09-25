import 'package:flutter/material.dart';

// ============================================================
// BONUS TASK: MIXIN
// ============================================================

mixin NotificationMixin {
  void triggerVibration() {
    print("📳 [VIBRATION]: Target Completed!");
  }
}

// ============================================================
// TASBEEH CLASS
// ============================================================

class Tasbeeh with NotificationMixin {
  // Private Properties
  String _dhikrName;
  int _counter;
  int _target;

  // Default Constructor
  Tasbeeh({
    required String name,
    int target = 33,
  })  : _dhikrName = name,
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

      if (_counter == _target) {
        print("Target Reached for $_dhikrName!");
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

// ============================================================
// FLUTTER START
// ============================================================

void main() {
  runApp(const MyApp());
}

// ============================================================
// MAIN APP
// ============================================================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Tasbeeh App",
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7F5),
      ),
      home: const TasbeehScreen(),
    );
  }
}

// ============================================================
// TASBEEH SCREEN
// ============================================================

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  Tasbeeh tasbeeh = Tasbeeh.subhanAllah();

  void increaseCounter() {
    final alreadyCompleted = tasbeeh.isCompleted;

    setState(() {
      tasbeeh.increment();
    });

    if (!alreadyCompleted && tasbeeh.isCompleted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF0F766E),
          content: Text("🎉 Target reached for ${tasbeeh.dhikrName}!"),
        ),
      );
    }
  }

  void resetCounter() {
    setState(() {
      tasbeeh.reset();
    });
  }

  void changeDhikr(String value) {
    setState(() {
      if (value == "SubhanAllah") {
        tasbeeh = Tasbeeh.subhanAllah();
      } else if (value == "Alhamdulillah") {
        tasbeeh = Tasbeeh.alhamdulillah();
      } else {
        tasbeeh = Tasbeeh.allahAkbar();
      }
    });
  }

  double get progress {
    if (tasbeeh.target == 0) return 0;
    return tasbeeh.counter / tasbeeh.target;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mosque_rounded),
            SizedBox(width: 8),
            Text(
              "Tasbeeh Counter",
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                children: [
                  // Header card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0F766E), Color(0xFF115E59)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(0.18),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Remember Allah",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Dhikr selection
                  Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Choose Dhikr",
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            value: tasbeeh.dhikrName,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFFF3F7F5),
                              prefixIcon: const Icon(Icons.favorite_rounded),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: "SubhanAllah",
                                child: Text("SubhanAllah"),
                              ),
                              DropdownMenuItem(
                                value: "Alhamdulillah",
                                child: Text("Alhamdulillah"),
                              ),
                              DropdownMenuItem(
                                value: "Allahu Akbar",
                                child: Text("Allahu Akbar"),
                              ),
                            ],
                            onChanged: (value) {
                              if (value != null) changeDhikr(value);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Counter card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 26, 20, 26),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 24,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          tasbeeh.dhikrName,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF115E59),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Target: ${tasbeeh.target}",
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Circular progress
                        SizedBox(
                          width: 230,
                          height: 230,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 230,
                                height: 230,
                                child: CircularProgressIndicator(
                                  value: progress,
                                  strokeWidth: 15,
                                  backgroundColor: const Color(0xFFE2ECE9),
                                  color: const Color(0xFF0F766E),
                                ),
                              ),
                              Container(
                                width: 190,
                                height: 190,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFFF5F7F5),
                                  border: Border.all(
                                    color: const Color(0xFFD9E7E2),
                                    width: 2,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${tasbeeh.counter}",
                                      style: const TextStyle(
                                        fontSize: 62,
                                        height: 1,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF0F766E),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      "${(progress * 100).round()}% completed",
                                      style: const TextStyle(
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        // Progress bar
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 9,
                            backgroundColor: const Color(0xFFE4ECE9),
                            color: const Color(0xFF0F766E),
                          ),
                        ),

                        const SizedBox(height: 26),

                        // Count button
                        SizedBox(
                          width: double.infinity,
                          height: 62,
                          child: ElevatedButton(
                            onPressed: increaseCounter,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0F766E),
                              foregroundColor: Colors.white,
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_circle_outline_rounded, size: 29),
                                SizedBox(width: 10),
                                Text(
                                  "COUNT",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Reset button
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: OutlinedButton.icon(
                            onPressed: resetCounter,
                            icon: const Icon(Icons.restart_alt_rounded),
                            label: const Text(
                              "RESET",
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF115E59),
                              side: const BorderSide(
                                color: Color(0xFFB7D2CB),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Status card
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: tasbeeh.isCompleted
                          ? const Color(0xFFE3F5E8)
                          : const Color(0xFFEAF5F2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          tasbeeh.isCompleted
                              ? Icons.check_circle_rounded
                              : Icons.auto_awesome_rounded,
                          color: const Color(0xFF0F766E),
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            tasbeeh.isCompleted
                                ? "Target Completed! MashaAllah 🎉"
                                : "Keep counting with focus and consistency.",
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF174E47),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    "📿 Make remembrance a beautiful daily habit.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black45,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

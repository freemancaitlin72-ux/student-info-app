import 'package:flutter/material.dart';

// ===========================================
// MAIN FUNCTION - Where the app starts
// Like the power button on your TV
// ===========================================

void main() {
  // runApp = Flutter command to start the app
  // MyApp() = Create our main widget
  // const = This widget never changes
  runApp(const MyApp());
}

// ===========================================
// MYAPP WIDGET - The root of our app
// StatelessWidget = This widget never changes (like your ID photo)
// ===========================================
class MyApp extends StatelessWidget {
  // Constructor - creates the widget
  const MyApp({super.key});
  // build = This method creates the user interface
  @override
  Widget build(BuildContext context) {
    // MaterialApp = Google-style wrapper for our entire app
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // title = Name shown when switching between apps
      title: 'Student Info App',
      // theme = Visual styling for the whole app
      theme: ThemeData(
        // primarySwatch = Main color scheme (like school uniform)
        primarySwatch: Colors.green,
        // APP BAR THEME - styles all app bars
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white, // Text/icon color
          centerTitle: true,
          elevation: 4, // Shadow depth
        ),
        // BUTTON THEME - styles all elevated buttons
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
            minimumSize: const Size(100, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        // TEXT THEME - styles all text
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ),
      // home = First screen users see when app opens
      home: const MyHomePage(),
    );
  }
}

// MYHOMEPAGE - Using Scaffold (STATELESS for now)
// StatelessWidget = This widget does NOT change yet
// ===========================================
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  // createState = Flutter calls this to create the state object
  @override
  State<MyHomePage> createState() => _MyHomePageState();

  Widget build(BuildContext context) {
    // Scaffold = Basic app structure (like walls of a room)
    return Scaffold(
      // ========== APP BAR (TOP SECTION) ==========
      appBar: AppBar(
        // title = Text shown in the app bar
        title: const Text("My Student Card"),

        // centerTitle = Center the title
        centerTitle: true,
        // actions = Buttons in the top bar (right side)
        actions: [
          // IconButton = Button with an icon
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // print = Shows message in console (for testing)
              print("Settings pressed");
            },
          ),
        ],
      ),

      // ========== BODY (MAIN CONTENT) ==========
      body: const Center(
        // Text = Displays text on screen
        child: Text("Welcome to my first app!"),
      ),
      // ========== FLOATING ACTION BUTTON ==========
      // Round button at bottom right
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("FAB pressed");
        },
        // child = What's inside the button
        child: const Icon(Icons.add),
      ),
      // ========== BOTTOM NAVIGATION ==========
      // Tabs at the bottom of the screen
      bottomNavigationBar: BottomNavigationBar(
        // items = List of tabs
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class _MyHomePageState extends State<MyHomePage> {
  // ========== STATE VARIABLES ==========
  // These variables CAN change over time
  // String = Text data
  String studentName = "Mpho";
  // Current favorite subject (will change when button pressed)
  String favoriteSubject = "TPG316C";
  // int = Whole number
  int subjectIndex = 0; // Tracks which subject we're on
  // List<String> = Collection of text items
  List<String> subjects = [
    "TPG316C", // Index 0
    "SOD316C", // Index 1
    "CMN316C", // Index 2
    "ITS316C", // Index 3
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Student Card"),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              print("Settings pressed");
            },
          ),
        ],
      ),
      // ========== BODY WITH VARIABLES ==========
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ===========================================
                // STUDENT INFO CARD - THIS IS WHAT WE WILL EXTRACT
                // ===========================================
                StudentInfoCard(
                  studentName: studentName,
                  favoriteSubject: favoriteSubject,
                ),
                // ===========================================
                // END OF CODE TO EXTRACT
                // ===========================================
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // setState = Tell Flutter "Something changed! Redraw!"
                      setState(() {
                        // Move to next subject, wrap around at end
                        // % = modulo operator (remainder after division)
                        subjectIndex = (subjectIndex + 1) % subjects.length;
                        // Update favoriteSubject with new subject from list
                        favoriteSubject = subjects[subjectIndex];
                      });
                    },
                    child: const Text("Change Subject"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class StudentInfoCard extends StatelessWidget {
  const StudentInfoCard({
    super.key,
    required this.studentName,
    required this.favoriteSubject,
  });

  final String studentName;
  final String favoriteSubject;

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding = Space INSIDE the container
      padding: const EdgeInsets.all(20),
      // decoration = Visual styling
      decoration: BoxDecoration(
        // color = Background color
        color: Colors.white, // Light blue
        // borderRadius = Rounded corners
        borderRadius: BorderRadius.circular(15),
        // border = Outline around the container
        border: Border.all(
          color: Colors.blue,
          width: 2, // 2 pixels thick
        ),
      ),
      // child = What's inside the container
      child: Column(
        children: [
          // Student Name Text (using state variable)
          Text(
            "Student Name: $studentName",
            style: const TextStyle(fontSize: 24),
          ),
          // SizedBox = Empty space for spacing
          const SizedBox(height: 10),
          // Favorite Subject Text (using state variable)
          Text(
            "Favorite Subject: $favoriteSubject",
            style: const TextStyle(fontSize: 20, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

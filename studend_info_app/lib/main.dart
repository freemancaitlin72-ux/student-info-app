import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'viewmodels/student_viewmodels.dart';
import 'views/student_view.dart';
void main() {
runApp(const MyApp());
}

// ===========================================
// MYAPP WIDGET - The root of our app
// StatelessWidget = This widget never changes (like your ID photo)
// ===========================================
class MyApp extends StatelessWidget {
const MyApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Student Info App',
theme: ThemeData(primarySwatch: Colors.blue),
// ChangeNotifierProvider - the CONNECTOR
// It creates the ViewModel and makes it available to all widgets below
home: ChangeNotifierProvider(

   //create: Creates the ViewModel ONCE when app starts
// Important: Use create: NOT value: for objects that should live
create: (context) => StudentViewModel(),
// child: The first screen that can access this ViewModel
child: const StudentView(),
),
);
}
}

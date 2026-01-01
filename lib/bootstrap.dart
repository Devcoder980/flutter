import 'package:flutter/material.dart';
import 'app.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Add any initialization logic here
  // e.g., Firebase, local storage, etc.
  
  runApp(const App());
}

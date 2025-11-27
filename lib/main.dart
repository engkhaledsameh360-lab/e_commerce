import 'package:flutter/material.dart';
import 'core/di/dependency_injection.dart' as di;
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.initDI();
  runApp(const MyApp());
}

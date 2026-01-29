import 'package:chatbot/feature/chat_screen.dart';
import 'package:chatbot/my_app.dart';
import 'package:flutter/material.dart';

import 'service_locator.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const MyApp());
}




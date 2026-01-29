import 'package:chatbot/cubit/chat_bot_cubit/chat_bot_cubit.dart';
import 'package:chatbot/feature/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'service_locator.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<ChatBotCubit>(create: (context) => sl<ChatBotCubit>()),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,

            home: const ChatScreen(),
          ),
        );
      },
    );
  }
}

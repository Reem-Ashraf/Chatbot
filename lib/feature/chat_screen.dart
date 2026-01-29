import 'package:chatbot/cubit/chat_bot_cubit/chat_bot_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<ChatBotCubit, ChatBotState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Column(
            children: [
              if (context.read<ChatBotCubit>().messages.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      'No messages yet. Start the conversation!',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: context.read<ChatBotCubit>().messages.length,
                    itemBuilder: (context, index) {
                      final message = context
                          .read<ChatBotCubit>()
                          .messages[index];
                      return ListTile(
                        title: Align(
                          alignment: message.isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: message.isUser
                                  ? Colors.grey
                                  : Colors.grey[800],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              message.content,
                              style: TextStyle(
                                color: message.isUser
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (state is ChatBotLoading)
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(),
                ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        controller: context
                            .read<ChatBotCubit>()
                            .messageController,
                        decoration: const InputDecoration(
                          hintText: 'Type your message...',
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (value) {
                          context.read<ChatBotCubit>().getChatBotResponse(
                            message: value,
                          );
                        },
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      if (context
                          .read<ChatBotCubit>()
                          .messageController
                          .text
                          .trim()
                          .isNotEmpty) {
                        context.read<ChatBotCubit>().getChatBotResponse(
                          message: context
                              .read<ChatBotCubit>()
                              .messageController
                              .text,
                        );
                        context.read<ChatBotCubit>().messageController.clear();
                      }
                    },
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

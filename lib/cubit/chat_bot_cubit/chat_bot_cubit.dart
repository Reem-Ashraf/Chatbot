import 'package:bloc/bloc.dart';
import 'package:chatbot/model/message_model.dart';
import 'package:chatbot/repo/chat_bot_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';

part 'chat_bot_state.dart';

class ChatBotCubit extends Cubit<ChatBotState> {
  ChatBotCubit({required this.chatBotRepo}) : super(ChatBotInitial());
  ChatBotRepo chatBotRepo;
  TextEditingController messageController = TextEditingController();
  List<MessageModel> messages = [];
  Future<void> getChatBotResponse({required String message}) async {
    // add user message to messages list
    emit(ChatBotLoading());
    if (message.trim().isEmpty) {
      return;
    }
    messages.add(
      MessageModel(isUser: true, content: message, timestamp: DateTime.now()),
    );
    emit(UserMessageAdded());

    try {
      emit(ChatBotLoading());
      final response = await chatBotRepo.sendMessage(message);
      messages.add(
        MessageModel(
          isUser: false,
          content: response,
          timestamp: DateTime.now(),
        ),
      );
      emit(ChatBotSuccess());
    } catch (e) {
      emit(ChatBotFailure(error: e.toString()));
    }
  }
}

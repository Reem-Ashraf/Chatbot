part of 'chat_bot_cubit.dart';

@immutable
sealed class ChatBotState {}

final class ChatBotInitial extends ChatBotState {}

final class ChatBotLoading extends ChatBotState {}
class UserMessageAdded extends ChatBotState {
}

final class ChatBotSuccess extends ChatBotState {

}

final class ChatBotFailure extends ChatBotState {
  final String error;
  ChatBotFailure({required this.error});
}

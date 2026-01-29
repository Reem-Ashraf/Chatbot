import 'package:chatbot/core/api/dio_consumer.dart';
import 'package:chatbot/cubit/chat_bot_cubit/chat_bot_cubit.dart';
import 'package:chatbot/repo/chat_bot_repo.dart';
import 'package:dio/dio.dart';

import 'package:get_it/get_it.dart';

final sl = GetIt.instance;
Future<void> setupServiceLocator() async {
  sl.registerLazySingleton(() => DioConsumer(dio: Dio()));
  sl.registerFactory(() => ChatBotRepo(api: sl<DioConsumer>()));
  sl.registerFactory(() => ChatBotCubit(chatBotRepo: sl<ChatBotRepo>()));
}

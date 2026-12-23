part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}
final class ChatLoading extends ChatState {
  final List<ChatMessageModel> messages;
  ChatLoading(this.messages);
}

final class ChatSuccess extends ChatState {
  final List<ChatMessageModel> messages;
  ChatSuccess(this.messages);
}

final class ChatError extends ChatState {
  final String errorMessage;
  final List<ChatMessageModel> messages;

  ChatError(this.errorMessage, this.messages);
}
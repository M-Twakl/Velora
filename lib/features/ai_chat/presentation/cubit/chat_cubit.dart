import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/repositories/chat_repository.dart';

sealed class ChatState extends Equatable {
  final List<ChatMessageEntity> messages;
  const ChatState(this.messages);

  @override
  List<Object?> get props => [messages];
}

final class ChatInitial extends ChatState {
  const ChatInitial() : super(const []);
}

final class ChatLoading extends ChatState {
  const ChatLoading(super.messages);
}

final class ChatSuccess extends ChatState {
  const ChatSuccess(super.messages);
}

final class ChatError extends ChatState {
  final String errorMessage;
  const ChatError(this.errorMessage, super.messages);

  @override
  List<Object?> get props => [errorMessage, messages];
}

class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _repository;
  final List<ChatMessageEntity> _messages = [];

  ChatCubit(this._repository) : super(const ChatInitial());

  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || state is ChatLoading) return;

    _messages.add(
      ChatMessageEntity(
        text: trimmed,
        isUser: true,
        timestamp: DateTime.now(),
      ),
    );
    emit(ChatLoading(List.unmodifiable(_messages)));

    final result = await _repository.sendMessage(
      history: _messages,
      systemPrompt: 'ai_chat.system_prompt'.tr(),
    );

    result.fold(
      onFailure: (f) => emit(ChatError(f.message, List.unmodifiable(_messages))),
      onSuccess: (reply) {
        _messages.add(
          ChatMessageEntity(
            text: reply.isEmpty ? 'common.error_generic'.tr() : reply,
            isUser: false,
            timestamp: DateTime.now(),
          ),
        );
        emit(ChatSuccess(List.unmodifiable(_messages)));
      },
    );
  }
}

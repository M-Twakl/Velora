import '../../../../core/utils/result.dart';
import '../entities/chat_message_entity.dart';

abstract class ChatRepository {
  Future<Result<String>> sendMessage({
    required List<ChatMessageEntity> history,
    required String systemPrompt,
  });
}

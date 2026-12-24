import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/repositories/chat_repository.dart';

abstract class GeminiChatRemoteDataSource {
  Future<String> generateReply({
    required List<ChatMessageEntity> history,
    required String systemPrompt,
  });
}

class GeminiChatRemoteDataSourceImpl implements GeminiChatRemoteDataSource {
  final DioClient _client;

  GeminiChatRemoteDataSourceImpl(this._client);

  @override
  Future<String> generateReply({
    required List<ChatMessageEntity> history,
    required String systemPrompt,
  }) async {
    final apiKey = AppConfig.geminiApiKey;
    if (apiKey.isEmpty) {
      throw StateError('missing_api_key');
    }

    final contents = history
        .map(
          (m) => {
            'role': m.isUser ? 'user' : 'model',
            'parts': [
              {'text': m.text},
            ],
          },
        )
        .toList();

    final response = await _client.post(
      'models/${AppConfig.geminiModel}:generateContent',
      options: Options(headers: {'x-goog-api-key': apiKey}),
      data: {
        'system_instruction': {
          'parts': [
            {'text': systemPrompt},
          ],
        },
        'contents': contents,
      },
    );

    final data = response.data as Map<String, dynamic>?;
    final candidates = data?['candidates'] as List?;
    if (candidates == null || candidates.isEmpty) {
      throw FormatException('Empty Gemini response');
    }
    final content = candidates.first['content'] as Map<String, dynamic>?;
    final parts = content?['parts'] as List?;
    final text = parts?.first?['text'] as String?;
    return text?.trim() ?? '';
  }
}

class ChatRepositoryImpl implements ChatRepository {
  final GeminiChatRemoteDataSource _remote;

  ChatRepositoryImpl(this._remote);

  @override
  Future<Result<String>> sendMessage({
    required List<ChatMessageEntity> history,
    required String systemPrompt,
  }) async {
    try {
      final reply = await _remote.generateReply(
        history: history,
        systemPrompt: systemPrompt,
      );
      return Success(reply);
    } on StateError {
      return Error(ValidationFailure('ai_chat.missing_api_key'.tr()));
    } on DioException {
      return Error(NetworkFailure('common.network_error'.tr()));
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }
}

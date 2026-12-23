import 'dart:convert';


import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;


import '../../../../../../models/chat_models.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());


  final List<ChatMessageModel> _messages = [];


  final String _webhookUrl = 'https://mohamedtwaklelbazz.app.n8n.cloud/webhook-test/customer-support';

  Future<void> sendMessage(String text, {String sessionId = 'user_session_1'}) async {
    if (text.trim().isEmpty) return;


    _messages.add(ChatMessageModel(text: text, isUser: true));
    emit(ChatLoading(List.from(_messages)));

    try {
      final response = await http.post(
        Uri.parse(_webhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'session_id': sessionId,
          'message': text,
        }),
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);

        final chatResponse = ChatResponseModel.fromJson(responseData);


        _messages.add(ChatMessageModel(text: chatResponse.reply, isUser: false));
        emit(ChatSuccess(List.from(_messages)));
      } else {
        emit(ChatError('Connection Failed ${response.statusCode}', List.from(_messages)));
      }
    } catch (e) {
      emit(ChatError('Network error $e', List.from(_messages)));
    }
  }


}

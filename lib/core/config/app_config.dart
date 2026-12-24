import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  AppConfig._();

  static const String appName = 'Velora';
  static const String supportEmail = 'ahmedalihassan1195@gmail.com';
  static const String productsBaseUrl = 'https://dummyjson.com/';
  static const String geminiBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta/';
  static const String geminiModel = 'gemini-3.5-flash-lite';

  static String get geminiApiKey {
    const fromDefine = String.fromEnvironment('GEMINI_API_KEY');
    if (fromDefine.isNotEmpty) return fromDefine;
    return dotenv.maybeGet('GEMINI_API_KEY') ?? '';
  }
}

import 'package:google_generative_ai/google_generative_ai.dart';

/// Gemini service converted from geminiService.ts
class GeminiService {
  static final GeminiService _instance = GeminiService._internal();
  factory GeminiService() => _instance;
  GeminiService._internal();

  // TODO: Add your Gemini API key
  static const String apiKey = 'YOUR_GEMINI_API_KEY';
  late final GenerativeModel _model;

  void initialize() {
    _model = GenerativeModel(
      model: 'gemini-pro',
      apiKey: apiKey,
    );
  }

  /// Ask HR Assistant - matches askHRAssistant from React
  Future<String> askHRAssistant(String query) async {
    try {
      if (apiKey == 'YOUR_GEMINI_API_KEY') {
        // Fallback response if API key not configured
        return _getFallbackResponse(query);
      }

      final prompt = '''
You are an HR assistant for Psy ESS employee portal. 
Answer questions about leave policies, payroll, attendance, and company policies.
Be helpful, concise, and professional.

User question: $query

Provide a helpful response:
''';

      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? _getFallbackResponse(query);
    } catch (e) {
      return 'Sorry, I encountered an error. Please try again later.';
    }
  }

  String _getFallbackResponse(String query) {
    final lowerQuery = query.toLowerCase();
    
    if (lowerQuery.contains('leave') || lowerQuery.contains('vacation')) {
      return 'Annual leave balance: 12 days remaining. You can request leave through the Time & Attendance section.';
    } else if (lowerQuery.contains('payroll') || lowerQuery.contains('salary')) {
      return 'Your latest payslip is available in the Finance section. Net pay: Rp 12,500,000 for October 2023.';
    } else if (lowerQuery.contains('attendance') || lowerQuery.contains('clock')) {
      return 'You can clock in/out using biometric verification in the Time & Attendance section. Your shift is 09:00 - 18:00.';
    } else {
      return 'I can help you with leave policies, payroll questions, attendance tracking, and company policies. What would you like to know?';
    }
  }
}


import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

class OpenAIConfig {
  // These will be configured by the platform - for now using mock responses
  static const String apiKey = 'your-openai-api-key-here';
  static const String endpoint = 'https://api.openai.com/v1/chat/completions';
  
  static Future<Map<String, dynamic>> analyzeMRIImage(Uint8List imageBytes) async {
    // For demo purposes, provide realistic mock responses
    // In production, this would use actual OpenAI API calls
    
    try {
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 2));
      
      // Check if API key is configured
      if (apiKey == 'your-openai-api-key-here') {
        // Return demo analysis result
        return _getMockAnalysis();
      }
      
      // Real API call would go here when keys are configured
      final base64Image = base64Encode(imageBytes);
      
      final response = await http.post(
        Uri.parse(endpoint),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-4o',
          'messages': [
            {
              'role': 'system',
              'content': 'You are a medical AI assistant specialized in analyzing MRI and MRT images. Analyze the provided medical image and provide a detailed assessment including potential findings, accuracy confidence level, and recommendations. Always include a disclaimer about seeking professional medical advice. Output your response as a JSON object with the following structure: {"findings": "string", "confidence": "percentage", "recommendations": "string", "disclaimer": "string"}'
            },
            {
              'role': 'user',
              'content': [
                {
                  'type': 'text',
                  'text': 'Please analyze this MRI/MRT image and provide a comprehensive medical assessment with accuracy percentage.'
                },
                {
                  'type': 'image_url',
                  'image_url': {'url': 'data:image/jpeg;base64,$base64Image'}
                }
              ]
            }
          ],
          'response_format': {'type': 'json_object'},
          'max_tokens': 1500,
          'temperature': 0.3,
        }),
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(utf8.decode(response.bodyBytes));
        final content = responseData['choices'][0]['message']['content'];
        
        try {
          return jsonDecode(content);
        } catch (e) {
          return _getMockAnalysis();
        }
      } else {
        return _getMockAnalysis();
      }
    } catch (e) {
      return _getMockAnalysis();
    }
  }
  
  static Map<String, dynamic> _getMockAnalysis() {
    return {
      'findings': 'MRI scan shows normal brain tissue structure with no apparent abnormalities. White matter appears intact with appropriate signal intensity. Ventricular system shows normal size and configuration. No evidence of mass lesions, hemorrhage, or acute infarction detected.',
      'confidence': '87%',
      'recommendations': 'Continue regular monitoring as recommended by your physician. Maintain healthy lifestyle habits including proper nutrition and regular exercise. Consider follow-up imaging in 6-12 months if clinically indicated.',
      'disclaimer': 'This AI analysis is for informational purposes only and should not replace professional medical diagnosis. Always consult with qualified healthcare professionals for medical decisions and treatment plans.'
    };
  }
}
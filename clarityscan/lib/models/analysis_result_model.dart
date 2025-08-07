class AnalysisResultModel {
  final String findings;
  final String confidence;
  final String recommendations;
  final String disclaimer;
  final DateTime timestamp;

  AnalysisResultModel({
    required this.findings,
    required this.confidence,
    required this.recommendations,
    required this.disclaimer,
    required this.timestamp,
  });

  factory AnalysisResultModel.fromJson(Map<String, dynamic> json) {
    return AnalysisResultModel(
      findings: json['findings'] ?? 'No findings available',
      confidence: json['confidence'] ?? '0%',
      recommendations: json['recommendations'] ?? 'No recommendations available',
      disclaimer: json['disclaimer'] ?? 
          'This analysis is for informational purposes only and should not replace professional medical advice.',
      timestamp: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'findings': findings,
      'confidence': confidence,
      'recommendations': recommendations,
      'disclaimer': disclaimer,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  bool get hasValidResults {
    return findings.isNotEmpty && 
           confidence.isNotEmpty && 
           confidence != '0%' &&
           !findings.toLowerCase().contains('error') &&
           !findings.toLowerCase().contains('failed');
  }
}
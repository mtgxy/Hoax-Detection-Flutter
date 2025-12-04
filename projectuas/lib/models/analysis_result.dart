class AnalysisResult {
  final String id;
  final String inputSummary;
  final double riskScore;
  final String verdict;
  final String sourceAnalysis;
  final String contentAnalysis;
  final String factCheckingSummary;
  final DateTime createdAt;

  AnalysisResult({
    required this.id,
    required this.inputSummary,
    required this.riskScore,
    required this.verdict,
    required this.sourceAnalysis,
    required this.contentAnalysis,
    required this.factCheckingSummary,
    required this.createdAt,
  });

  // ============================
  // Convert JSON → Dart object
  // ============================
  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    return AnalysisResult(
      id: json['id'],
      inputSummary: json['input_summary'],
      riskScore: (json['risk_score'] as num).toDouble(),
      verdict: json['verdict'],
      sourceAnalysis: json['source_analysis'],
      contentAnalysis: json['content_analysis'],
      factCheckingSummary: json['fact_checking_summary'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  // ============================
  // Convert Dart object → JSON
  // ============================
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "input_summary": inputSummary,
      "risk_score": riskScore,
      "verdict": verdict,
      "source_analysis": sourceAnalysis,
      "content_analysis": contentAnalysis,
      "fact_checking_summary": factCheckingSummary,
      "created_at": createdAt.toIso8601String(),
    };
  }
}

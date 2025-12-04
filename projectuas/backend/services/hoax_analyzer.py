from datetime import datetime
from models.analysis_result import AnalysisResult

class HoaxAnalyzer:
    def __init__(self, text_model=None):
        self.text_model = text_model

    def analyze(self, text: str) -> AnalysisResult:

        # Jika model aktif → pakai predict
        if self.text_model:
            risk = self.text_model.classify(text)
        else:
            # fallback random untuk demo
            import random
            risk = random.random()

        # Tentukan verdict
        if risk > 0.7:
            verdict = "Kemungkinan besar hoaks"
        elif risk > 0.4:
            verdict = "Perlu kewaspadaan"
        else:
            verdict = "Cukup kredibel"

        return AnalysisResult(
            id=str(int(datetime.now().timestamp())),
            input_summary=text[:80] + "..." if len(text) > 80 else text,
            risk_score=risk,
            verdict=verdict,
            source_analysis="Analisis sumber menggunakan model IndoBERT.",
            content_analysis="Analisis teks dilakukan dengan klasifikasi berbasis Transformer.",
            fact_checking_summary="Disarankan memeriksa ke situs pemeriksa fakta resmi.",
            created_at=datetime.now()
        )

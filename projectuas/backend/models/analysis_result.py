from pydantic import BaseModel
from datetime import datetime

class AnalysisResult(BaseModel):
    id: str
    input_summary: str
    risk_score: float
    verdict: str
    source_analysis: str
    content_analysis: str
    fact_checking_summary: str
    created_at: datetime

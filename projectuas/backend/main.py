# main.py
from fastapi import FastAPI, UploadFile, File, Form
from fastapi.middleware.cors import CORSMiddleware

from services.hoax_analyzer import HoaxAnalyzer
from services.indo_bert_classifier import IndoBertHoaxModel   # ✔ diperbaiki
from models.analysis_result import AnalysisResult

app = FastAPI(title="Hoax Detection API")

app.add_middleware(
    CORSMiddleware,
        allow_origins=["*"],
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
)

# === LOAD MODEL INDO BERT DI AWAL ===
try:
    indo_model = IndoBertHoaxModel(model_path="models/indo_hoax_classifier")
    analyzer = HoaxAnalyzer(text_model=indo_model)
    print("IndoBERT hoax model loaded successfully.")
except Exception as e:
    print("Gagal load model IndoBERT:", e)
    analyzer = HoaxAnalyzer(text_model=None)

# =============================
# 1. ANALISIS TEKS / URL
# =============================
@app.post("/analyze", response_model=AnalysisResult)
async def analyze_text(text_or_url: str = Form(...)):
    result = analyzer.analyze(text_or_url)
    return result

# =============================
# 2. ANALISIS FILE (gambar/pdf)
# =============================
@app.post("/analyze-media", response_model=AnalysisResult)
async def analyze_media(file: UploadFile = File(...)):
    file_name = file.filename
    text = f"Berkas yang dianalisis: {file_name}"
    result = analyzer.analyze(text)
    return result

@app.get("/")
async def root():
    return {"message": "Hoax Detection API with IndoBERT is running"}

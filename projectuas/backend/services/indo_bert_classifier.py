from transformers import AutoTokenizer, AutoModelForSequenceClassification
import torch
import torch.nn.functional as F

class IndoBertHoaxModel:
    def __init__(self, model_path="indolem/indobert-base-uncased"):
        try:
            print("Loading IndoBERT model...")
            self.tokenizer = AutoTokenizer.from_pretrained(model_path)
            self.model = AutoModelForSequenceClassification.from_pretrained(
                model_path,
                num_labels=2  # 0 = Valid, 1 = Hoaks
            )
            print("IndoBERT model loaded successfully.")
        except Exception as e:
            print("Gagal memuat model IndoBERT:", e)
            self.model = None
            self.tokenizer = None

    def classify(self, text: str):
        if self.model is None:
            # fallback jika model gagal dimuat
            return 0.5  # risiko sedang

        inputs = self.tokenizer(text, return_tensors="pt", truncation=True, padding=True)

        with torch.no_grad():
            outputs = self.model(**inputs)
            logits = outputs.logits
            probs = F.softmax(logits, dim=1).cpu().numpy()[0]

        # probabilitas hoaks = class index 1
        hoax_risk = float(probs[1])
        return hoax_risk

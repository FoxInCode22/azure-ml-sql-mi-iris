
import os
import json
import joblib
import numpy as np

def init():
    global model
    model_path = os.path.join(os.getenv('AZUREML_MODEL_DIR'), 'iris_model.pkl')
    try:
        model = joblib.load(model_path)
        print(f"Model loaded from {model_path}")
    except Exception as e:
        print(f"Model loading failed: {e}")
        raise

def run(raw_data):
    try:
        if isinstance(raw_data, str):
            payload = json.loads(raw_data)
        else:
            payload = raw_data
        data = payload.get("data") or payload.get("input_data", {}).get("data")
        if not data:
            raise ValueError("Input data is missing or incorrectly formatted")
        X = np.array(data)
        if X.ndim != 2 or X.shape[1] != 4:
            raise ValueError("Input data must be a 2D array with 4 features")
        y_pred = model.predict(X).tolist()
        return json.dumps({"predictions": y_pred})
    except Exception as e:
        return json.dumps({"error": str(e)})
    
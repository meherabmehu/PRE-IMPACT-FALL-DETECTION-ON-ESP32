# Pre-Impact Fall Detection on ESP32

A reproducible TinyML project for pre-impact fall detection from a waist-worn inertial sensor. The project trains a compact 3-class model, evaluates cross-dataset behaviour, exports an INT8 TensorFlow Lite Micro model, and provides ESP32/Wokwi deployment files.

## Pipeline

```text
Public datasets → preprocessing → subject/grouped evaluation → FP32 training
→ full INT8 quantisation → ESP32 firmware → Wokwi/live sensor or KFall replay
```

## Repository map

- `data/` — dataset acquisition instructions only; raw datasets are not redistributed.
- `notebooks/` — Kaggle end-to-end training notebook.
- `src/` — training, preprocessing, evaluation and model code.
- `firmware/` — PlatformIO ESP32 firmware and model headers.
- `wokwi/` — Wokwi circuit and configuration.
- `models/` — trained FP32 and INT8 model artifacts.
- `results/` — experiment summaries and report.
- `tools/` — model/header and replay-data utilities.

## Quick start

### Kaggle
Use the notebook in `notebooks/kaggle_training_fixed.ipynb`, attach the four datasets, and run the training instructions in `data/DATASETS.md`.

### Wokwi / ESP32
Open `wokwi/` as a PlatformIO project in VS Code. Build with:

```powershell
& "$env:USERPROFILE\.platformio\penv\Scripts\pio.exe" run
```

The physical live-sensor firmware uses `REPLAY_MODE 0`. The KFall replay firmware uses `REPLAY_MODE 1` and requires `replay_data.h`.

## Hardware

ESP32 DevKit V1, MPU6050/GY-521, active buzzer, red LED and 220 ohm resistor. I2C is SDA GPIO21 and SCL GPIO22. MPU6050 AD0 is connected to GND, giving address 0x68.

## Dataset policy

Raw datasets are not included. Download them from their official or authorised repositories and follow their terms and citation requirements. KFall data must not be redistributed.

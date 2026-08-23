# Pre-Impact Fall Detection on ESP32

A low-cost wearable inertial-sensor system for detecting fall-related motion and pre-impact alert states with a compact INT8 TinyML model running on an ESP32 DevKit V1.

> Current status: Kaggle training completed, INT8 model exported, ESP32 firmware compiled, Wokwi circuit verified, and a real KFall trial replayed successfully through the trained model.

---

## Project Overview

This project implements a wearable fall-detection system using an ESP32 microcontroller and an MPU6050/GY-521 inertial measurement unit.

The system reads acceleration and angular-velocity signals from a waist-mounted inertial sensor, converts the readings into a six-channel input sequence, applies the same preprocessing used during model training, runs an INT8 TensorFlow Lite Micro model, and activates an LED and buzzer when a fall or alert state is detected.

The six model input channels are:

```text
ax, ay, az, gx, gy, gz
# Motor Vibration Analysis using ESP32 and ADXL345

## Overview

This project demonstrates a low-cost motor condition monitoring system using an **ESP32 Development Board** and an **ADXL345 3-axis accelerometer**. Vibration data from a rotating motor is acquired in real time and transmitted to a computer, where it is processed and analyzed using **MATLAB**. Fast Fourier Transform (FFT) is used to convert the vibration signal from the time domain to the frequency domain, enabling the identification of vibration characteristics and potential motor faults.

The project serves as an introduction to vibration analysis, signal processing, and predictive maintenance techniques.

---

## Features

- Real-time vibration data acquisition
- ESP32-based wireless/serial data collection
- ADXL345 3-axis accelerometer interface
- MATLAB-based signal processing
- Fast Fourier Transform (FFT) analysis
- Frequency spectrum visualization
- Low-cost motor health monitoring system

---

## Hardware Used

| Component | Description |
|----------|-------------|
| ESP32 Development Board | Microcontroller for data acquisition |
| ADXL345 | 3-axis MEMS Accelerometer |
| DC Motor | Test motor for vibration measurement |
| Jumper Wires | Electrical connections |
| USB Cable | Programming and serial communication |

---

## Software Used

- Arduino IDE
- MATLAB
- Git
- GitHub

---

## Project Structure

```
Motor_Vibration_Analysis/
│
├── Arduino/
│   └── motor_vibration.ino
│
├── MATLAB/
│   └── motor_vibration_analysis.m
│
├── Images/
│   ├── Screenshot 1
│   └── Screenshot 2
│
└── README.md
```

---

## Working Principle

1. The ADXL345 accelerometer measures vibrations produced by the motor.
2. The ESP32 reads acceleration values from the sensor.
3. The vibration data is transmitted to the computer through serial communication.
4. MATLAB reads the acquired data.
5. Signal preprocessing is performed if required.
6. Fast Fourier Transform (FFT) is applied to obtain the frequency spectrum.
7. The dominant vibration frequencies are identified and visualized.

---

## MATLAB Analysis

The MATLAB script performs:

- Reading vibration data
- Signal visualization
- Fast Fourier Transform (FFT)
- Frequency spectrum plotting
- Peak frequency identification

These analyses help understand the vibration characteristics of the motor and can assist in detecting abnormal operating conditions.

---

## Arduino Program

The Arduino code:

- Initializes the ADXL345 sensor
- Reads X, Y, and Z-axis acceleration values
- Sends vibration data through serial communication
- Enables continuous real-time monitoring

---

## Results

The project successfully demonstrates:

- Stable acquisition of vibration signals
- Real-time data transmission
- Frequency-domain analysis using FFT
- Visualization of motor vibration characteristics

Sample output images are available in the **Images** folder.

---

## Applications

- Predictive Maintenance
- Motor Health Monitoring
- Industrial Condition Monitoring
- Fault Diagnosis
- Educational Signal Processing Projects

---

## Future Improvements

- Wireless IoT monitoring using Wi-Fi
- Cloud-based vibration logging
- Machine learning-based fault classification
- Automatic fault detection
- Real-time dashboard for vibration monitoring
- Support for multiple vibration sensors

---

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/pranavnandakumar-techie/Motor-Vibration-Analysis.git
```

### 2. Upload Arduino Code

- Open the Arduino sketch.
- Select the ESP32 board.
- Upload the code to the ESP32.

### 3. Connect the Hardware

Connect the ADXL345 to the ESP32 using the I²C interface.

### 4. Run MATLAB Script

Open MATLAB and execute:

```matlab
motor_vibration_analysis.m
```

The script will process the acquired vibration data and display the FFT spectrum.

---

## Author

**Pranav Nandakumar**

Electronics and Communication Engineering  
IIITDM Kancheepuram

GitHub: https://github.com/pranavnandakumar-techie

---

## License

This project is licensed under the MIT License.

---

## Acknowledgements

- IIITDM Kancheepuram
- ESP32 Development Community
- Arduino Community
- MathWorks MATLAB Documentation

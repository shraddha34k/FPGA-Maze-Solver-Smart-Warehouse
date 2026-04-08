# 🤖 FPGA Based Smart Warehouse Maze Solver

This project presents a hybrid architecture combining FPGA and Raspberry Pi for real-time maze solving and smart agricultural warehouse monitoring.

---

## 🔧 Features
- Real-time maze solving using FPGA
- Parallel processing using Verilog HDL
- Dynamic path navigation (no pre-defined map)
- IoT-based monitoring using Raspberry Pi
- Live camera streaming and image capture
- Wireless data transmission to web dashboard
- Environmental monitoring (temperature, gas, soil)

---

## 🛠️ Components Used
- FPGA (Verilog HDL)
- Raspberry Pi
- Camera Module
- Sensors (Temperature, Gas, Soil)
- Wireless Communication
- Robot Chassis

---

## ⚙️ System Architecture
- FPGA handles maze solving logic and sensor processing
- Raspberry Pi manages communication and web dashboard
- Camera module provides live tracking and captures images at dead-ends
- Data is transmitted wirelessly to a web interface

---

## ⚙️ Working
The FPGA processes sensor inputs and performs maze-solving using parallel processing.

The robot makes real-time decisions at each junction without any pre-defined map.

Raspberry Pi receives data from FPGA and sends it to a web dashboard for live monitoring.

The camera module streams live video and captures images when dead-ends are detected.

---

## 📂 Project Files
- FPGA Code → Maze solving logic (Verilog)
- Raspberry Pi Code → Communication + Dashboard (Python)
- Presentation → Project explanation and results

---

## 🚀 Advantages
- Faster than microcontroller-based systems
- Real-time decision making
- Scalable architecture
- Suitable for smart agriculture and warehouses

---

## 🚀 Future Scope
- AI-based navigation
- Cloud integration (IoT platforms)
- Pest detection using computer vision
- Smart agriculture automation

---

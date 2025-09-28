# 🚗 Vehicle Cruise Control Using PID Controller

## 📌 Overview
This project demonstrates the design and simulation of a **vehicle cruise control system** using a **PID controller** in MATLAB/Simulink.  
The aim is to maintain a desired vehicle speed while handling disturbances such as road slopes, load variations, and sudden changes in reference speed.

## 📂 Project Contents
codes/ → MATLAB scripts (.m files)
docs/ → Project report (PDF)
model/ → Simulink model (.slx)


## ⚙️ How It Works
- The vehicle dynamics are modeled as a **first-order system** where acceleration depends on throttle force and resistance (friction, drag).
- A **PID controller** (Proportional–Integral–Derivative) continuously adjusts throttle input based on speed error.
- Various test cases are simulated:
  - Step change in reference speed  
  - Road slope disturbance  
  - Different vehicle masses (loads)  
  - Fuel economy mode (limited acceleration)  

## 🖥️ Tools Used
- **MATLAB R2023a** (compatible with other versions)  
- **Simulink** with Control System Toolbox  

## 📊 Key Results
- The PID controller successfully maintains target speed (~75 km/h) with minimal overshoot.  
- Effective rejection of disturbances (like uphill/downhill roads).  
- Demonstrated importance of PID tuning for system stability.  

## 📖 Files Included
- `file1.m` – Base vehicle dynamics simulation  
- `file2.m` – PID implementation  
- `file3.m` – Disturbance handling (road slope)  
- `file4.m` – Fuel economy (limited throttle)  
- `vehicle_cruise.slx` – Complete Simulink model  
- `Report.pdf` – Detailed report with methodology, simulations, and conclusions  

## ✨ Learning Outcomes
- How feedback control maintains speed in real-world systems.  
- Role of PID parameters in system stability and accuracy.  
- Practical use of MATLAB/Simulink for control engineering.  

## 📝 Author
- **Yash Tarale**  
- Department of Electrical & Electronics Engineering  
- Jain College of Engineering, Belagavi  

---

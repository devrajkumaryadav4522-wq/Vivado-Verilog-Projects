#🚦 Two-Road Traffic Light Controller

A Finite State Machine (FSM)-based traffic light controller designed using Verilog HDL and simulated in Xilinx Vivado 2019.2.

📌 Project Overview

This project controls traffic signals at a two-road intersection:

- Road A: North-South
- Road B: East-West

The controller uses a four-state FSM to manage the traffic light sequence and ensure that both roads do not receive a green signal simultaneously.

⚙️ Tools Used

- Verilog HDL
- Xilinx Vivado 2019.2
- Vivado Simulator

🔄 FSM State Sequence

State| Road A| Road B
S0| 🟢 Green| 🔴 Red
S1| 🟡 Yellow| 🔴 Red
S2| 🔴 Red| 🟢 Green
S3| 🔴 Red| 🟡 Yellow

Sequence: S0 → S1 → S2 → S3 → S0

⏱️ Simulation Timing

Traffic Signal| Duration
Road A Green| 10 clock cycles
Road A Yellow| 3 clock cycles
Road B Green| 10 clock cycles
Road B Yellow| 3 clock cycles

Note: These are simulation timings, not real-world traffic durations.

📂 Project Structure

Traffic-Light-Controller/
│
├── Design/
│   └── traffic_light_controller.v
│
├── Testbench/
│   └── traffic_light_tb.v
│
├── Simulation/
│   └── behavioral_waveform.png
│
├── RTL-Analysis/
│   └── rtl_schematic.png
│
├── Synthesis/
│   └── synthesized_schematic.png
│
└── README.md

🧪 Design Verification

- Verilog testbench development
- Behavioral simulation
- RTL analysis
- Logic synthesis
- Synthesized schematic inspection

🚀 Future Improvements

- Real-time traffic signal timing
- Pedestrian crossing system
- Emergency vehicle priority
- FPGA hardware implementation

🎯 Learning Outcomes

- FSM-based digital design
- Verilog HDL programming
- Sequential and combinational logic
- Simulation and waveform analysis
- RTL synthesis using Vivado

---

Developed by: Devraj Yadav

⚡ Smart Energy Meter Using Verilog

A Verilog HDL-based Smart Energy Meter designed to calculate electrical power, accumulate energy consumption, and detect overload conditions.

📌 Project Description

This project implements a digital smart energy meter using Verilog HDL. The design accepts voltage and current values as inputs and calculates the instantaneous power consumed by a load.

The system also accumulates energy consumption in watt-hours (Wh) and generates an overload signal when the power exceeds the configured maximum limit.

✨ Features
Voltage measurement
Current measurement
Instantaneous power calculation
Energy consumption calculation
Overload detection
64-bit energy accumulator
Active-high reset
Synthesizable RTL
Verilog simulation testbench
🧩 Block Diagram
                  ┌─────────────────────────┐
                  │                         │
   Voltage ──────►│                         │──────► Power (W)
                  │                         │
   Current ──────►│   SMART ENERGY METER    │──────► Energy (Wh)
                  │                         │
   Clock ────────►│       VERILOG HDL       │──────► Overload
                  │                         │
   Reset ────────►│                         │
                  │                         │
                  └─────────────────────────┘

⚙️ Working Principle

The instantaneous electrical power is calculated using:

Power = Voltage × Current


For example:

Voltage = 230 V
Current = 2 A

Power = 230 × 2
      = 460 W


Energy is calculated using:

Energy (Wh) = Power (W) × Time (hours)


In the simplified simulation model, one clock cycle represents one second:

Energy = Energy + Power / 3600


Note: The current implementation uses integer arithmetic. Fractional Wh values are truncated. For a practical energy meter, fixed-point arithmetic should be used to preserve fractional energy.

🚨 Overload Detection

The default maximum power limit is:

MAX_POWER = 5000 W


If the calculated power exceeds this value:

overload = 1


Otherwise:

overload = 0


Example:

230 V × 25 A = 5750 W

5750 W > 5000 W

Overload = 1

📂 Project Structure
smart-energy-meter/
│
├── rtl/
│   └── smart_energy_meter.v
│
├── tb/
│   └── tb_smart_energy_meter.v
│
├── README.md
│
└── LICENSE

🔌 Module Interface
Inputs
Signal	Width	Description
clk	1 bit	System clock
reset	1 bit	Active-high reset
voltage	16 bits	Voltage input in volts
current	16 bits	Current input in amperes
Outputs
Signal	Width	Description
power	32 bits	Instantaneous power in watts
energy_wh	64 bits	Accumulated energy in Wh
overload	1 bit	Overload indication
🧪 Simulation Test Cases
Test Case 1 — Normal Load
Voltage  = 230 V
Current  = 2 A
Power    = 460 W
Overload = 0

Test Case 2 — High Load
Voltage  = 230 V
Current  = 10 A
Power    = 2300 W
Overload = 0

Test Case 3 — Overload
Voltage  = 230 V
Current  = 25 A
Power    = 5750 W
Overload = 1

💻 Simulation Using Icarus Verilog

Compile the design:

iverilog -o smart_energy_meter_tb \
    rtl/smart_energy_meter.v \
    tb/tb_smart_energy_meter.v


Run the simulation:

vvp smart_energy_meter_tb

📊 Expected Output
======================================
       SMART ENERGY METER TEST
======================================
Voltage     = 230 V
Current     = 2 A
Power       = 460 W
Energy      = 0 Wh
Overload    = 0
--------------------------------------
Voltage     = 230 V
Current     = 10 A
Power       = 2300 W
Energy      = 0 Wh
Overload    = 0
--------------------------------------
Voltage     = 230 V
Current     = 25 A
Power       = 5750 W
Energy      = 0 Wh
Overload    = 1
======================================

🛠️ Tools

The project can be simulated using:

Icarus Verilog
Verilator
ModelSim
QuestaSim
Vivado Simulator
🚀 Future Enhancements
ADC interface for real voltage/current sensors
RMS voltage and current calculation
Power factor measurement
Fixed-point energy calculation
kWh measurement
Electricity bill calculation
LCD/OLED display
Seven-segment display
UART communication
SPI/I2C sensor interface
FPGA board implementation
Real-time energy monitoring
IoT/cloud connectivity
🎯 Applications
Smart home energy monitoring
FPGA-based energy measurement
Industrial power monitoring
IoT energy monitoring
Verilog HDL academic projects
Digital power-monitoring systems
📜 License

This project is intended for educational and research purposes.
# ⏱️ Digital Stopwatch ASIC Implementation

## 📝 Overview
This repository contains a complete **digital stopwatch ASIC implementation** using open-source IC design tools (OSIC) and the **IHP SG13G2 130nm BiCMOS PDK**.  
It demonstrates the full ASIC flow from RTL to GDSII for a 4-digit stopwatch with millisecond precision.

## 🧠 System Architecture
![Stopwatch System Architecture](System%20architecture.png)

*Figure: Block diagram of the digital stopwatch system*

## ⚙️ Implementation Details

### RTL Design
- 4-digit decimal counter (0.000s to 9.999s)
- Start, stop, increment, and clear control logic
- Seven-segment display controller
- SystemVerilog implementation

### ASIC Flow
- SV2V conversion for OpenROAD compatibility
- RTL synthesis with Yosys (target: SG13G2 PDK)
- Place and Route with OpenROAD
- GDSII generation & visualization using KLayout

## 📊 Implementation Results

<div align="center">
  <img src="3.1_Openlane screenshot\Screenshot.png" alt="OpenROAD Implementation" width="40%" style="margin-right: 10px;"/>
  <img src="3.4_KLayout pictures/final2.png" alt="KLayout GDSII Visualization" width="44%"/>
</div>

<p align="center">
  <em>Place and Route results from OpenROAD   &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;  &nbsp;&nbsp;&nbsp;&nbsp;    GDSII layout visualized in KLayout</em>  &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;
</p>



## 🛠️ Environment Setup

### Requirements
- IIC-OSIC-TOOLS Docker container
- IHP SG13G2 PDK
- SV2V converter
- KLayout

### Documentation
For a detailed walk-through of the flow and setup instructions, see the [Digital_Design_with_OSIC_tools.pdf](Digital_Design_with_OSIC_tools.pdf) document in this repo..

## 📚 References

This project follows:
- Open-source digital IC design flow
- IHP SG13G2 PDK usage
- SystemVerilog to GDSII process
- Stopwatch architecture and specifications

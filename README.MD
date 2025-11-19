
# **DESIGN, SIMULATION AND IMPLEMENTATION OF 4-BIT WALLACE TREE MULTIPLIER USING ALTERA FPGA**

---

## **AIM**

To design a 4-bit Wallace Tree Multiplier using Verilog HDL and to perform functional simulation.  
To synthesize the design and implement it on the Altera DE1-SoC FPGA.

---

## **REQUIREMENTS**

- **EDA Tool:** Altera Quartus Prime v17  
- **Hardware:** DE1-SoC FPGA Board  
- **Language Used:** Verilog HDL  

---

## **ABOUT THE EXPERIMENT**

The Wallace Tree multiplier is an efficient hardware multiplier architecture that reduces partial products using a tree-like structure of adders.  
In this experiment, a **4-bit Wallace Tree Multiplier** is designed using:

- **Partial Product Generation**  
- **Half Adders**  
- **Full Adders**  
- **Reduction Stages (Wallace Levels)**  
- **Final Summation Stage**

The design aims to achieve faster multiplication by reducing the critical path delay compared to a regular array multiplier.

---

## **ARCHITECTURE / BLOCK DIAGRAM**

The following image represents the structure used for implementing the 4-bit Wallace Tree multiplier:

![Wallace Tree Architecture](./wallace_mux.jpg)


---

## **FILES INCLUDED IN THIS FOLDER**

| File | Description |
|------|-------------|
| **fa.v** | Full Adder module used in Wallace reduction |
| **ha.v** | Half Adder module used in Wallace reduction |
| **top.v** | Main Wallace Tree multiplier module |
| **top_tb.v** | Testbench used for functional simulation |
| **w_mux.qpf / w_mux.qsf** | Quartus project files |
| **db/** | Database folder generated after compilation |
| **incremental_db/** | Database used for incremental compilation |
| **output_files/** | Contains FPGA programming files (.sof, .pof) |
| **simulation/** | Simulation folder created by Quartus |
| **w_mux_nativelink_simulation.rpt** | Native simulation report |
| **wallace_mux.jpg** | Architecture image displayed in this README |

---

## **PROJECT WORKFLOW**

### **1. Design Entry**
All modules (Half Adder, Full Adder, Main Multiplier) are written in Verilog HDL.  
The hierarchy is organized with **top.v** as the main module.

### **2. Functional Simulation**
Using **top_tb.v**, the design is simulated to verify:

- Correct generation of partial products  
- Correct reduction by Wallace tree  
- Accurate 8-bit multiplication results  

Simulation is performed using Quartus RTL Simulator.

### **3. RTL Schematic Generation**
Quartus automatically generates the RTL schematic representing the hierarchical design of the Wallace Tree.

### **4. Technology Mapping**
After synthesis, device-specific logic elements (LEs), LUTs, and carry chains are mapped, which can be viewed in the Technology Schematic.

### **5. FPGA Implementation**
Pin assignments are configured (if implemented on hardware).  
The design is compiled and can be programmed onto the DE1-SoC board.

---

## **HOW TO RUN THE PROJECT**

### **To Simulate**
1. Open the Quartus project file (**w_mux.qpf**)  
2. Go to:  
   **Tools → Run Simulation Tool → RTL Simulation**  
3. Select **top_tb.v** as the testbench  
4. Run and observe waveforms

### **To Synthesize**
1. Open project  
2. Click **Processing → Start Compilation**

### **To Program FPGA**
1. Connect DE1-SoC  
2. Open **Programmer**  
3. Load `.sof` file from *output_files*  
4. Click **Start**

---

## **RESULT**

The 4-bit Wallace Tree Multiplier was successfully:

- Designed using Verilog HDL  
- Simulated using RTL simulation  
- Synthesized in Quartus Prime  
- Verified through RTL, Technology schematic, and simulation waveforms  
- Made ready for FPGA implementation  

The multiplier produced correct 8-bit results for all tested input combinations.

---
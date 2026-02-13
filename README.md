# Hardware Implementation of Stein's Binary GCD Algorithm  
### VHDL-Based Synchronous Digital Design

---

## 📌 Project Overview

This project presents a complete RTL hardware implementation of **Stein’s Binary GCD Algorithm** using **VHDL**.  
The design follows a structured digital systems methodology based on **datapath and control unit separation**, implemented as a **synchronous sequential architecture** suitable for FPGA deployment.

Unlike the classical Euclidean algorithm, Stein’s method eliminates division operations and replaces them with:

- Bitwise shifts  
- Subtraction  
- Magnitude comparison  

This makes the algorithm highly efficient for hardware realization.

---

## 🎯 Objectives

- Implement Stein’s Binary GCD algorithm in synthesizable VHDL
- Design a clean **Datapath + FSM Controller** architecture
- Develop a fully synchronous system with deterministic timing
- Verify correctness using a self-checking testbench
- Ensure FPGA synthesis compatibility

---

## 🧠 Algorithm Background

Stein’s Algorithm (Binary GCD) computes the Greatest Common Divisor using the following properties:

1. If both numbers are even:  
   `gcd(a, b) = 2 × gcd(a/2, b/2)`
2. If one is even and the other odd:  
   divide the even number by 2.
3. If both are odd:  
   `gcd(a, b) = gcd(|a − b|/2, min(a, b))`
4. Terminate when `A = B` or `B = 0`.

Final result:
GCD = A << k

Where `k` represents the number of extracted common factors of 2.

---

## 🏗 System Architecture

The system follows classical digital design principles:

          +-------------------+
          |   Controller FSM  |
          +---------+---------+
                    |
                    | Control Signals
                    |
          +---------v---------+
          |      Datapath     |
          |  (Registers + ALU)|
          +-------------------+
                    |
                    v
                Result

### Top-Level Interface

| Signal   | Direction | Description |
|-----------|------------|--------------|
| clk       | Input      | System clock |
| reset     | Input      | Synchronous reset |
| start     | Input      | Starts computation |
| A_in      | Input      | 16-bit operand A |
| B_in      | Input      | 16-bit operand B |
| result    | Output     | Computed GCD |
| done      | Output     | Computation complete flag |

---

## 🧩 Datapath Design

The datapath contains:

- 16-bit register `reg_A`
- 16-bit register `reg_B`
- 5-bit counter `reg_k`
- 16-bit subtractor
- Magnitude comparator
- Zero detector
- Parity detectors
- Shift logic (implemented via wiring)

### Supported Operations

- Load operands
- Shift A
- Shift B
- Shift both
- Swap registers
- Subtract B from A
- Compute final result

All registers are updated synchronously on the rising clock edge.

---

## 🎛 Control Unit (FSM)

The controller is implemented as a **Moore Finite State Machine**.

### FSM States

- `S_IDLE`
- `S_LOAD`
- `S_PRE_CHECK`
- `S_BOTH_EVEN`
- `S_A_EVEN`
- `S_B_EVEN`
- `S_COMPARE`
- `S_SWAP`
- `S_SUB`
- `S_FINISH`

The FSM generates control signals based on current state and datapath status flags.

---

## 🔬 Verification & Simulation

A self-checking testbench verifies functionality.

### Example Test Case

A = 270
B = 192
Expected GCD = 6


Simulation confirms:

- Correct state transitions
- Proper control sequencing
- Accurate final result
- Correct `done` signal behavior

Clock frequency used in simulation:
100 MHz (10 ns period)


---

## ⏱ Performance Characteristics

- Variable latency (input-dependent)
- One datapath operation per clock cycle
- No division circuitry required
- Very low LUT utilization
- Fully synthesizable

Estimated FPGA resource usage (16-bit design):

- ~37 flip-flops
- ~50–100 LUTs
- Minimal combinational depth

---

## 📂 Repository Structure

.
├── Stein_Top.vhd
├── Stein_Datapath.vhd
├── Stein_Controller.vhd
├── Stein_TB.vhd
├── Stein_GCD_Report.pdf
└── README.md


---

## 🚀 Advantages Over Euclidean Hardware

| Feature | Euclidean | Stein |
|----------|------------|--------|
| Division Required | Yes | No |
| Hardware Complexity | High | Low |
| FPGA Suitability | Moderate | Excellent |
| Power Consumption | Higher | Lower |

Stein’s algorithm is significantly more hardware-friendly due to shift-subtract operations.

---

## 🔮 Possible Extensions

- Parameterized bit-width using VHDL generics
- 32-bit / 64-bit support
- Extended GCD (Bézout coefficients)
- Pipelined architecture
- Integration into RSA/ECC accelerators
- Systolic parallel implementation

---

## 📚 References

1. J. Stein, *Computational Problems Associated with Racah Algebra*, 1967.  
2. D. Knuth, *The Art of Computer Programming, Vol. 2*, 1997.  
3. IEEE Std 1076-2019, *VHDL Language Reference Manual*.  

---

## 👨‍💻 Author

**Ashraf Sohail Al-Kahlout**  
Computer Engineering  
Digital Systems Design Project  

---

## 📜 License

This project is intended for educational and academic use.

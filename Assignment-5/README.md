# Assignment-5: FSM-Based Asynchronous FIFO Controller

## Overview
This assignment implements an **FSM-Based Asynchronous FIFO (First-In, First-Out) Controller** in Verilog HDL. It safely transfers data between two independent clock domains (write clock and read clock) using separate Write and Read Finite State Machines (`wr_fsm.v`, `rd_fsm.v`) and a reset synchronizer (`rst_sync.v`) to prevent metastability and reliably handle full/empty conditions.

## Directory Structure
```text
Assignment-5/
├── rtl/
│   ├── async_fifo_fsm_top.v   # Top-level module integrating FIFO & FSM controllers
│   ├── wr_fsm.v               # Write-domain FSM controller
│   ├── rd_fsm.v               # Read-domain FSM controller
│   └── rst_sync.v             # Reset synchronizer + 64x8 async FIFO
├── tb/
│   └── tb_async_fifo_fsm.v    # Testbench for verification
├── docs/                      # Waveforms, console output, FSM diagrams
└── README.md
```

## Results

| Case | clkA | clkB | wr | rd | full_cycles | empty_cycles | Result |
|---|---|---|---|---|---|---|---|
| 1 | 100 MHz | 100 MHz | 1998 | 1994 | 0 | 5 | PASS |
| 2 | 100 MHz | 75 MHz | 1554 | 1493 | 222 | 5 | PASS |
| 3 | 75 MHz | 100 MHz | 1498 | 1494 | 0 | 256 | PASS |

## Observations
- **Case 1:** Rates are equal, FULL never asserted, EMPTY only at startup.
- **Case 2:** Writer is faster, FIFO fills, FULL asserts (222 cycles), throughput limited by read rate.
- **Case 3:** Reader is faster, EMPTY asserts frequently (256 cycles), throughput limited by write rate.
- **All cases:** Data order 0–63, 64–127, 128–191, 192–255 (wraps back to 0) is correct. No loss or corruption, no write when FULL, no read when EMPTY.

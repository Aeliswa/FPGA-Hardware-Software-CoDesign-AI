%%writefile docs/latency_analysis.md

# Registered MAC: Clock-Cycle and Latency Analysis

## 1. Objective
To evaluate the clock-dependent behaviour of the registered
Multiply-Accumulate (MAC) architecture.

## 2. Architecture
The registered MAC computes:

Y = (A * B) + C

The result is stored in a 17-bit output register.

## 3. Simulation Results

| Test | Expected | Actual | Result |
|---|---:|---:|---|
| Cycle 1 | 23 | 23 | PASS |
| Cycle 2 | 64 | 64 | PASS |
| Cycle 3 | 130 | 130 | PASS |
| Synchronous reset | 0 | 0 | PASS |

The output remained unchanged between rising clock edges
when the inputs were modified.

## 4. Observations

1. The output updates on the rising clock edge.
2. The output holds its previous value between clock edges.
3. The synchronous reset sets the output to zero at the
   next rising clock edge.
4. The registered architecture introduces one-cycle
   input-to-output latency.

## 5. Conclusion

Simulation confirms the expected clock-dependent behaviour
of the registered MAC architecture.

The experiment demonstrates sequential output storage,
clock synchronization and synchronous reset functionality.

## 6. Limitations

The experiment is based on RTL simulation.
No physical FPGA timing or hardware measurements
have been performed.

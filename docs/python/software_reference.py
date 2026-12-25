
"""
FPGA-Oriented Hardware/Software Co-Design
Python Software Reference Model

Operation:
Y = (A * B) + C
"""

import numpy as np
import time


def mac_unit(a, b, c):
    """Multiply-Accumulate operation."""
    return (a * b) + c


def matrix_vector_multiply(matrix, vector):
    """Perform matrix-vector multiplication."""
    results = []

    for row in matrix:
        accumulator = 0

        for a, b in zip(row, vector):
            accumulator = mac_unit(a, b, accumulator)

        results.append(accumulator)

    return results


# Test input
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

vector = [1, 2, 3]

# Execute software model
start_time = time.perf_counter()

output = matrix_vector_multiply(matrix, vector)

end_time = time.perf_counter()

print("Matrix:")
print(np.array(matrix))

print("\nInput Vector:")
print(np.array(vector))

print("\nSoftware Output:")
print(output)

print("\nExecution Time:")
print(f"{(end_time - start_time) * 1e6:.2f} microseconds")

# Functional verification
expected_output = [14, 32, 50]

assert output == expected_output, "Verification FAILED!"

print("\nFUNCTIONAL VERIFICATION: PASSED")

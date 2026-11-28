import math

# Initialise the array holding 1024 sine values
values = []

# Compute the sine wave data
for i in range(1024):
    # Map i onto the range [0, 2*pi]
    angle = (i / 1024) * 2 * math.pi
    # Compute the sine and map it to the range -128 to 127
    sine_value = int((127 / 2) * math.sin(angle)) + 128
    values.append(sine_value)

# Convert decimal numbers to strings
decimal_values = [str(val) for val in values]

# Write the COE file
with open("sine_wave.coe", "w") as coe_file:
    coe_file.write("memory_initialization_radix=10;\n")
    coe_file.write("memory_initialization_vector=\n")
    for val in decimal_values:
        coe_file.write(f"{val},\n")
    coe_file.write(";\n")
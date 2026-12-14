# set the working dir, where all compiled verilog goes
vlib work

# compile all system verilog modules in mux.sv to working dir
# could also have multiple verilog files
vlog part2.sv

#load simulation using mux as the top level simulation module
vsim part2

#log all signals and add some signals to waveform window
log {/*}
# add wave {/*} would add all items in top level simulation module
add wave {/*}

# ---------- Function 0: A + B (uses the RCA) ----------
force {Function} 2#00

# 0000 + 0000 -> 00000000 (0)
force {A} 2#0000
force {B} 2#0000
run 10ns

# 0111 + 0001 -> 00001000 (8)
force {A} 2#0111
force {B} 2#0001
run 10ns

# 1111 + 0001 -> 00010000 (16)
force {A} 2#1111
force {B} 2#0001
run 10ns

# 1111 + 1111 -> 00011110 (30)
force {A} 2#1111
force {B} 2#1111
run 10ns

# ---------- Function 1: reduction OR ----------
force {Function} 2#01

# all zeros -> 00000000
force {A} 2#0000
force {B} 2#0000
run 10ns

# 1 is only in A -> 00000001
force {A} 2#1000
force {B} 2#0000
run 10ns

# 1 is only in B -> 00000001
force {A} 2#0000
force {B} 2#0001
run 10ns

# 1 is in both A & B -> 00000001
force {A} 2#0001
force {B} 2#0001
run 10ns

# ---------- Function 2: reduction AND ----------
force {Function} 2#10

# all zeros -> 00000000
force {A} 2#0000
force {B} 2#0000
run 10ns

# all ones -> 00000001
force {A} 2#1111
force {B} 2#1111
run 10ns

# All 1's in A and not all 1 in B -> 00000000
force {A} 2#1111
force {B} 2#1110
run 10ns

# All 1's in B and not all 1 in A -> 00000000
force {A} 2#0111
force {B} 2#1111
run 10ns


# ---------- Function 3: concatenation {A, B} ----------
force {Function} 2#11

# all zeros -> 00000000
force {A} 2#0000
force {B} 2#0000
run 10ns

# all ones -> 11111111
force {A} 2#1111
force {B} 2#1111
run 10ns

# all ones -> 01011010
force {A} 2#0101
force {B} 2#1010
run 10ns


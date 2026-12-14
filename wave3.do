# set the working dir, where all compiled verilog goes
vlib work

# compile part3
vlog part3.sv

# load simulation using part3 as the top level simulation module
vsim part3

# log all signals and add them to the waveform window
log {/*}
add wave {/*}

# repeating clock: low at 0 ns, high at 5 ns, repeating every 10 ns
force {Clock} 0 0ns, 1 5ns -repeat 10ns

# ---------- Function 0: A + B ----------
# reset
force {Reset_b}  1
force {Data}     2#0000
force {Function} 2#000
run 10ns
# -> 00000000 (0)

# 3 + 0 (B is 0 after reset) -> 00000011 (3)
force {Reset_b}  0
force {Data}     2#0011
run 10ns

# 3 + 3 (feedback: B is now 3) -> 00000110 (6)
force {Data}     2#0011
run 10ns

# 15 + 6, result needs bit 4 -> 00010101 (21)
force {Data}     2#1111
run 10ns

# 15 + 5: register is 00010101, B is only the low 4 bits (0101) -> 00010100 (20)
force {Data}     2#1111
run 10ns

# 0 + 4: register is 00010100, B = 0100 -> 00000100 (4)
force {Data}     2#0000
run 10ns

# ---------- Function 1: A * B ----------
# reset -> 00000000
force {Reset_b}  1
force {Data}     2#0101
force {Function} 2#001
run 10ns

# 5 * 0 (multiply by zero) -> 00000000 (0)
force {Reset_b}  0
force {Data}     2#0101
run 10ns

# load B using add: 3 + 0 -> 00000011 (3)
force {Data}     2#0011
force {Function} 2#000
run 10ns

# 2 * 3 -> 00000110 (6)
force {Data}     2#0010
force {Function} 2#001
run 10ns

# 5 * 6 -> 00011110 (30)
force {Data}     2#0101
run 10ns

# 15 * 14 (B = low 4 bits of 30 = 1110) -> 11010010 (210)
force {Data}     2#1111
run 10ns

# reset, then load 15 -> 00001111
force {Reset_b}  1
force {Data}     2#1111
force {Function} 2#000
run 10ns
force {Reset_b}  0
run 10ns

# 15 * 15, largest product, uses all 8 bits -> 11100001 (225)
force {Function} 2#001
run 10ns

# ---------- Function 2: B << A ----------
# reset -> 00000000
force {Reset_b}  1
force {Data}     2#0000
force {Function} 2#010
run 10ns

# load B using add: 3 + 0 -> 00000011 (3)
force {Reset_b}  0
force {Data}     2#0011
force {Function} 2#000
run 10ns

# 3 << 0 (shift by zero) -> 00000011 (3)
force {Data}     2#0000
force {Function} 2#010
run 10ns

# 3 << 1 -> 00000110 (6)
force {Data}     2#0001
run 10ns

# 6 << 2 -> 00011000 (24)
force {Data}     2#0010
run 10ns

# 8 << 1 (B = low 4 bits of 24 = 1000), result lands in bit 4 -> 00010000 (16)
force {Data}     2#0001
run 10ns

# reset, then load 15 -> 00001111
force {Reset_b}  1
force {Data}     2#1111
force {Function} 2#000
run 10ns
force {Reset_b}  0
run 10ns

# 15 << 7 overflows 8 bits, only the low 8 bits are kept -> 10000000 (128)
force {Data}     2#0111
force {Function} 2#010
run 10ns

# reset, then load 1 -> 00000001
force {Reset_b}  1
force {Data}     2#0001
force {Function} 2#000
run 10ns
force {Reset_b}  0
run 10ns

# 1 << 15, shifted out completely -> 00000000 (0)
force {Data}     2#1111
force {Function} 2#010
run 10ns

# ---------- Function 3: hold ----------
# reset -> 00000000
force {Reset_b}  1
force {Data}     2#0000
force {Function} 2#011
run 10ns

# load 15 using add: 15 + 0 -> 00001111
force {Reset_b}  0
force {Data}     2#1111
force {Function} 2#000
run 10ns

# 15 * 15 -> 11100001 (225), so upper bits are non-zero
force {Function} 2#001
run 10ns

# hold with Data = 0000 -> 11100001 (225)
force {Data}     2#0000
force {Function} 2#011
run 10ns

# hold with Data changing -> 11100001
force {Data}     2#0101
run 10ns

# hold -> 11100001
force {Data}     2#1010
run 10ns

# hold -> 11100001
force {Data}     2#1111
run 10ns

# ---------- Function 4 to 7: unused, default branch (hold) ----------
# register is still 11100001, and every one of these should keep it

# Function 4 -> 11100001
force {Data}     2#0111
force {Function} 2#100
run 10ns

# Function 5 -> 11100001
force {Data}     2#0011
force {Function} 2#101
run 10ns

# Function 6 -> 11100001
force {Data}     2#1111
force {Function} 2#110
run 10ns

# Function 7 -> 11100001
force {Data}     2#0001
force {Function} 2#111
run 10ns

# ---------- Reset is synchronous ----------
# register is 11100001, raise reset in the middle of a cycle
force {Reset_b}  1
force {Data}     2#0101
force {Function} 2#011
run 4ns
# no rising edge yet, so the register should still be 11100001

run 6ns
# rising edge happened, so the register clears -> 00000000

# release reset, recover: 9 + 0 -> 00001001 (9)
force {Reset_b}  0
force {Data}     2#1001
force {Function} 2#000
run 10ns
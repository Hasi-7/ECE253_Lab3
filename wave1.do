# set the working dir, where all compiled verilog goes
vlib work

# compile all system verilog modules in mux.sv to working dir
# could also have multiple verilog files
vlog part1.sv

#load simulation using mux as the top level simulation module
vsim part1

#log all signals and add some signals to waveform window
log {/*}
# add wave {/*} would add all items in top level simulation module
add wave {/*}

# All zeros
force {a} 4'b0000
force {b} 4'b0000
force {c_in} 0
run 10ns

# All ones
force {a} 4'b1111
force {b} 4'b1111
force {c_in} 1
run 10ns

# 1 + 1, sum = 0, c_out = 1
force {a} 4'b0001
force {b} 4'b0001
force {c_in} 0
run 10ns

# 1+ 1 + 1, so s_
force {a} 4'b0001
force {b} 4'b0001
force {c_in} 1
run 10ns

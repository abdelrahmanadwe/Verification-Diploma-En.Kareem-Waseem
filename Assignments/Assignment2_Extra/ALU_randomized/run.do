vlib work
vlog ALU.v ALU_tb.sv ALU_package.sv +cover -covercells
vsim -voptargs=+acc work.ALU_4_bit_tb -cover
add wave *
coverage save ALU_4_bit.ucdb -du ALU_4_bit -onexit
run -all
coverage exclude -src ALU.v -line 26 -code s
coverage exclude -src ALU.v -line 26 -code b
# vcover report ALU_4_bit.ucdb -details -annotate -all -output coverage_rpt.txt
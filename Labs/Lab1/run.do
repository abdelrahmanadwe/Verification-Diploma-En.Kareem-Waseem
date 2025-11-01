vlib work
vlog adder.v adder_tb.sv  +cover -covercells
vsim -voptargs=+acc work.adder_tb -cover
add wave *
coverage save adder_tb.ucdb -onexit -du adder
run -all
# vcover report adder_tb.ucdb -details -all -output coverage_rpt.txt
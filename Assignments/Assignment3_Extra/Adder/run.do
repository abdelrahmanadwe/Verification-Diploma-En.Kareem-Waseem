vlib work
vlog adder_package.sv adder.v adder_tb.sv  +cover -covercells
vsim -voptargs=+acc work.adder_tb -cover
add wave *
coverage save adder.ucdb -onexit 
run -all
# vcover report adder.ucdb -details -annotate -all -output coverage_rpt.txt
vlib work
vlog testing_pkg.sv alu.sv testing_tb.sv  +cover -covercells
vsim -voptargs=+acc work.testing_tb -cover
add wave *
coverage save alu.ucdb -onexit
run -all
# vcover report alu.ucdb -details -annotate -all -output coverage_rpt.txt
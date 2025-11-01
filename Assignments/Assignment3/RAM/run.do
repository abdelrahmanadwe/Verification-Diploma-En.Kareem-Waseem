vlib work
vlog RAM.sv RAM_tb.sv +cover -covercells
vsim -voptargs=+acc work.RAM_tb -cover
add wave *
coverage save RAM.ucdb -onexit
run -all
# vcover report RAM.ucdb -details -annotate -all -output coverage_rpt.txt
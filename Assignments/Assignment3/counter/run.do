vlib work
vlog counter_package.sv counter.v counter_tb.sv +cover -covercells
vsim -voptargs=+acc work.counter_tb -cover
add wave *
coverage save counter.ucdb -onexit
run -all
# vcover report counter.ucdb -details -annotate -all -output coverage_rpt.txt
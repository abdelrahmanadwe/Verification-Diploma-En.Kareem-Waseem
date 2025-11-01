vlib work
vlog counter.v counter_tb.sv counter_package.sv +cover -covercells
vsim -voptargs=+acc work.counter_tb -cover
add wave *
coverage save counter.ucdb -du counter -onexit
run -all
# vcover report counter.ucdb -details -annotate -all -output coverage_rpt.txt
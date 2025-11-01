vlib work
vlog *v +cover -covercells
vsim -voptargs=+acc work.counter_top -cover -sv_seed random -l slv.log
add wave *
add wave /counter_top/dut/counter_sva_bind/a_load
add wave /counter_top/dut/counter_sva_bind/a_stable
add wave /counter_top/dut/counter_sva_bind/a_increment
add wave /counter_top/dut/counter_sva_bind/a_increment
add wave /counter_top/dut/counter_sva_bind/a_max
add wave /counter_top/dut/counter_sva_bind/a_zero
add wave /counter_top/dut/counter_sva_bind/a_reset
coverage save counter_top.ucdb -onexit
run -all
# vcover report counter_top.ucdb -details -annotate -all -output coverage_rpt.txt
vlib work
vlog -f src_files.list +cover -covercells
vsim -voptargs=+acc work.alsu_top -classdebug -uvmcontrol=all -cover
add wave /alsu_top/alsuif/*
add wave /alsu_top/dut/sva/assert__check12
coverage save alsu.ucdb -onexit
run -all
# vcover report alsu.ucdb -details -annotate -all -output coverage_rpt.txt
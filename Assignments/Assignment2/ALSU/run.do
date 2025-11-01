vlib work
vlog ALSU_package.sv ALSU.v ALSU_tb.sv ALSU_golden_model.sv +cover -covercells
vsim -voptargs=+acc work.ALSU_tb -cover
add wave *
coverage save ALSU.ucdb -du ALSU -onexit
run -all
coverage exclude -src ALSU.v -line 120 -code b
coverage exclude -src ALSU.v -line 120 -code s
# vcover report ALSU.ucdb -details -annotate -all -output coverage_rpt.txt
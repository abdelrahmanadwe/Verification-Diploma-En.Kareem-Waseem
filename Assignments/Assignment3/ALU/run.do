vlib work
vlog alu_seq_pkg.sv alu.sv alu_seq_tb.sv  +cover -covercells
vsim -voptargs=+acc work.alu_seq_tb -cover
add wave *
coverage save alu_seq.ucdb -onexit
run -all
coverage exclude -src alu.sv -line 18 -code s
coverage exclude -src alu.sv -line 18 -code b
# vcover report alu_seq.ucdb -details -annotate -all -output coverage_rpt.txt
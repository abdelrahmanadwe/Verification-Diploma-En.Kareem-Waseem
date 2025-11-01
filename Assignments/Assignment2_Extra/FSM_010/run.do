vlib work
vlog FSM_010_package.sv FSM_010.v FSM_010_tb.sv FSM_010_golden_model.sv +cover -covercells
vsim -voptargs=+acc work.FSM_010_tb -cover
add wave *
coverage save FSM_010.ucdb -du FSM_010 -onexit
run -all
coverage exclude -src FSM_010.v -line 42 -code s
coverage exclude -src FSM_010.v -line 42 -code b
coverage exclude -du FSM_010 -togglenode {users_count[5]}
coverage exclude -du FSM_010 -togglenode {users_count[6]}
coverage exclude -du FSM_010 -togglenode {users_count[7]}
coverage exclude -du FSM_010 -togglenode {users_count[8]}
coverage exclude -du FSM_010 -togglenode {users_count[9]}
# vcover report FSM_010.ucdb -details -annotate -all -output coverage_rpt.txt
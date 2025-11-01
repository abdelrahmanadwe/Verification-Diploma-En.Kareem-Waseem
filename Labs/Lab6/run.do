vlib work
vlog -f src_files.list
vsim +UVM_VERBOSITY=UVM_MEDIUM -voptargs=+acc work.shift_reg_top -classdebug -uvmcontrol=all
add wave /shift_reg_top/shift_regif/*
run -all
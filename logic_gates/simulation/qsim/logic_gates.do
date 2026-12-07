onerror {exit -code 1}
vlib work
vlog -work work logic_gates.vo
vlog -work work logic_gates.vwf.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.logic_gates_vlg_vec_tst -voptargs="+acc"
vcd file -direction logic_gates.msim.vcd
vcd add -internal logic_gates_vlg_vec_tst/*
vcd add -internal logic_gates_vlg_vec_tst/i1/*
run -all
quit -f

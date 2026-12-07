onerror {exit -code 1}
vlib work
vlog -work work arithmetic_logic_unit.vo
vlog -work work Waveform.vwf.vt
vsim -novopt -c -t 1ps -L cycloneiv_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.arithmetic_logic_unit_vlg_vec_tst -voptargs="+acc"
vcd file -direction arithmetic_logic_unit.msim.vcd
vcd add -internal arithmetic_logic_unit_vlg_vec_tst/*
vcd add -internal arithmetic_logic_unit_vlg_vec_tst/i1/*
run -all
quit -f

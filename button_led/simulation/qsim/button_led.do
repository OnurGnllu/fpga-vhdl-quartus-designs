onerror {exit -code 1}
vlib work
vlog -work work button_led.vo
vlog -work work Waveform.vwf.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.button_led_vlg_vec_tst -voptargs="+acc"
vcd file -direction button_led.msim.vcd
vcd add -internal button_led_vlg_vec_tst/*
vcd add -internal button_led_vlg_vec_tst/i1/*
run -all
quit -f

vlib work
vmap work work
vlog +acc rtl/*.v
vsim -voptargs=+acc work.tb_vending_machine
add wave -r sim:/tb_vending_machine/*
add wave -r sim:/tb_vending_machine/dut/*
radix unsigned
run -all

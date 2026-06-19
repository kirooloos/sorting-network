transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/Users/kyrol/Workspace\ personal/sorting-network/sorting-network {C:/Users/kyrol/Workspace personal/sorting-network/sorting-network/SortingNetworkTop.v}
vlog -vlog01compat -work work +incdir+C:/Users/kyrol/Workspace\ personal/sorting-network/sorting-network {C:/Users/kyrol/Workspace personal/sorting-network/sorting-network/SortingNetwork.v}
vlog -vlog01compat -work work +incdir+C:/Users/kyrol/Workspace\ personal/sorting-network/sorting-network {C:/Users/kyrol/Workspace personal/sorting-network/sorting-network/SevenSegDriver.v}
vlog -vlog01compat -work work +incdir+C:/Users/kyrol/Workspace\ personal/sorting-network/sorting-network {C:/Users/kyrol/Workspace personal/sorting-network/sorting-network/SampleBuffer.v}
vlog -vlog01compat -work work +incdir+C:/Users/kyrol/Workspace\ personal/sorting-network/sorting-network {C:/Users/kyrol/Workspace personal/sorting-network/sorting-network/CompareSwap.v}


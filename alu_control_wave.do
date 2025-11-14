onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /alu_control_testbench/a
add wave -noupdate /alu_control_testbench/b
add wave -noupdate /alu_control_testbench/Cin
add wave -noupdate /alu_control_testbench/sel
add wave -noupdate /alu_control_testbench/out
add wave -noupdate /alu_control_testbench/Cout
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {483481 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 300
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {125938 ps} {519688 ps}

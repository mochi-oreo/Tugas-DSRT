v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 1630 -1570 1630 -1510 {lab=INPUT}
N 1390 -1680 1390 -1570 {lab=#net1}
N 1390 -1680 1710 -1680 {lab=#net1}
N 1710 -1680 1780 -1680 {lab=#net1}
N 1390 -1510 1390 -1430 {lab=GND}
N 1480 -1430 1780 -1430 {lab=GND}
N 1480 -1510 1480 -1430 {lab=GND}
N 1480 -1570 1630 -1570 {lab=INPUT}
N 1630 -1510 1670 -1510 {lab=INPUT}
N 1630 -1610 1670 -1610 {lab=INPUT}
N 1630 -1610 1630 -1570 {lab=INPUT}
N 1710 -1570 1710 -1540 {lab=OUTPUT}
N 1710 -1680 1710 -1640 {lab=#net1}
N 1710 -1610 1780 -1610 {lab=#net1}
N 1780 -1680 1780 -1610 {lab=#net1}
N 1710 -1510 1780 -1510 {lab=GND}
N 1710 -1480 1780 -1480 {lab=GND}
N 1780 -1480 1780 -1430 {lab=GND}
N 1710 -1570 1790 -1570 {lab=OUTPUT}
N 1390 -1430 1480 -1430 {lab=GND}
N 1780 -1510 1780 -1480 {lab=GND}
N 1710 -1580 1710 -1570 {lab=OUTPUT}
C {sky130_fd_pr/nfet_01v8.sym} 1690 -1510 0 0 {name=M1
W=0.5
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 1690 -1610 0 0 {name=M2
W=0.5
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {vsource.sym} 1390 -1540 0 0 {name=V1 value=1.8 savecurrent=false}
C {vsource.sym} 1480 -1540 0 0 {name=V2 value=0 savecurrent=false}
C {lab_pin.sym} 1630 -1550 0 0 {name=p1 sig_type=std_logic lab=INPUT}
C {gnd.sym} 1560 -1430 0 0 {name=l1 lab=GND}
C {code.sym} 1630 -1400 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.param mc_mm_switch=0
.param mc_pr_switch=1
"}
C {code_shown.sym} 1930 -1560 0 0 {name=spice only_toplevel=false value="
.option wnflag=0
.option savecurrents
.control
save all
dc v2 0 1.8 0.01
plot v(INPUT) v(OUTPUT)
op
.endc
"	}
C {lab_pin.sym} 1790 -1570 2 0 {name=p2 sig_type=std_logic lab=OUTPUT
}

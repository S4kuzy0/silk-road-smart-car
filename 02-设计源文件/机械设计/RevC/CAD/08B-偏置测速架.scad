// Rev C 08B. Link the fork PCB to the existing 16 angle bracket at a G slot.
// The shaft-facing end is x=0 (the end nearest the single vertical M3 slot).
// In use, keep the whole plate offset from the shaft; only the fork approaches
// the slotted perimeter of the disk. The STL lies flat for FDM printing.
length = 32;
width = 20;
thickness = 4;
mount_x = 6;
mount_length = 14;
mount_width = 3.6;
tie_x = 21;
tie_spacing = 10;
tie_length = 16;
tie_width = 3.85;
$fn = 72;

module slot(length, width, a=0) {
    rotate(a) hull() {
        for (s=[-1,1]) translate([s*(length-width)/2,0]) circle(d=width);
    }
}

linear_extrude(thickness)
difference() {
    translate([length/2,0]) offset(r=2) square([length-4,width-4],center=true);
    translate([mount_x,0]) slot(mount_length,mount_width,90);
    for(y=[-tie_spacing/2,tie_spacing/2]) translate([tie_x,y]) slot(tie_length,tie_width);
}

// Four adjustable edge clips for the existing Rev C chassis J slots. Units: mm.
// +X points to the USB/outboard end, +Y to the nose. Z=0 is the top of TC4.
part = "assembly"; // [assembly,print_plate,coupon,near_tail,far_tail,near_nose,far_nose,footprint]
pcb_length = 45;
pcb_width = 18;
pcb_thickness = 1.6;
pcb_center = [18, 33.5];
support_height = 18;
slot_gap = 2.30;
$fn = 48;

plate_center = [15,33.5];
j_x = 10;
j_y = 11;
stop_u = -11.5;
stop_v = 2;
foot_height = 4;
fit_clearance = 0.12; // Air on each in-plane edge; use calibrated thin pads only if needed.

module bar(x1,x2,y1,y2,z1,z2) {
    translate([x1,y1,z1]) cube([x2-x1,y2-y1,z2-z1]);
}
module round_profile(size, r) {
    offset(r=r) square([size[0]-2*r,size[1]-2*r],center=true);
}
module edge_clip(xshift=0, short_slot=false) {
    u=stop_u+xshift;
    v=stop_v;
    h=support_height;
    g=slot_gap;
    union() {
        difference() {
            hull() {
                linear_extrude(foot_height) round_profile([11,12.4],1.5);
                bar(u-2.60,u+1.0,v-4.0,v+2.9,0,foot_height);
            }
            translate([0,0,-0.01])
                linear_extrude(foot_height+0.02) round_profile([5.7,short_slot?7.4:8.8],0.8);
        }
        // Upright outside the end of the PCB.
        bar(u-2.60,u+0.02,v-2.8,v+2.8,0.01,h+g+2.2);
        // Small printed gusset, confined outside the long edge of the board.
        hull() {
            bar(u+0.01,u+5.0,v-2.6,v-0.35,0.02,foot_height);
            bar(u-0.20,u+0.55,v-2.6,v-0.35,h-4,h+0.02);
        }
        // Insulating ledge, limited to a short length at the corner.
        bar(u-0.1,u+3.7,v-2.0,v+0.78,h-2.7,h);
        bar(u-0.1,u+1.05,v-0.05,v+2.20,h-2.7,h);
        // Positive side stop. No ledge above the long row of header pins.
        bar(u-0.15,u+3.60,v-1.85,v,h-2.5,h+g+0.6);
        // Retaining lip at the short end. Keep the middle of the USB end open.
        bar(u-0.4,u+1.02,v-1.8,v+2.15,h+g,h+g+2.2);
    }
}
module shape(which) {
    mode = which=="near_tail" ? [2,1,1] :
           which=="far_tail"  ? [-4,-1,1] :
           which=="near_nose" ? [2,1,-1] : [-4,-1,-1];
    difference() {
        scale([mode[1],mode[2],1]) edge_clip(mode[0], which=="near_nose");
        // Provide a side pocket for the neighbouring positive-X battery H slot.
        if (which=="near_tail") bar(3.5,7,-8,-1.1,-0.05,4.1);
        // Keep the closest nose foot clear of the regulator mounting zone.
        if (which=="near_nose") bar(-20,8,4.95,8,-0.05,4.1);
    }
}
module at_corner(which,xs,ys) {
    // Fit changes are modelled as translation permitted by the two crossed slots.
    dx=xs*(pcb_length-45)/2 + xs*fit_clearance;
    dy=ys*(pcb_width-18)/2 + ys*fit_clearance;
    translate([plate_center[0]+xs*j_x+dx,plate_center[1]+ys*j_y+dy,0]) shape(which);
}
module placed_clips() {
    at_corner("near_tail",-1,-1); at_corner("far_tail",1,-1);
    at_corner("near_nose",-1,1); at_corner("far_nose",1,1);
}
module reference_pcb() {
    translate([pcb_center[0]-pcb_length/2,pcb_center[1]-pcb_width/2,support_height+0.015])
        cube([pcb_length,pcb_width,pcb_thickness]);
}
module slot_template() {
    // Footprint print used to verify the four J slots directly on real metal.
    difference() {
        linear_extrude(0.8) round_profile([30,32],2);
        for (x=[-j_x,j_x], y=[-j_y,j_y])
            translate([x,y,-0.01]) cylinder(d=3.4,h=0.82);
    }
}
module coupon() {
    // Exactly the same groove and retaining lip as the full clips.
    translate([13.0,0,-support_height+3.0])
        intersection() {
            edge_clip(0);
            bar(-15,-7.2, -14,6, support_height-3.0,support_height+slot_gap+2.2);
        }
}
if (part=="assembly") {
    color("Teal") placed_clips();
    color("DarkOliveGreen") reference_pcb();
} else if (part=="coupon") coupon();
else if (part=="footprint") slot_template();
else if (part=="print_plate") {
    translate([25,10,0]) shape("near_tail");
    translate([54,10,0]) shape("far_tail");
    translate([25,41,0]) shape("near_nose");
    translate([54,41,0]) shape("far_nose");
}
else shape(part);

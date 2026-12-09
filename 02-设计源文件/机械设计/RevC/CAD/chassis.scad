// Rev C single-layer TC4 chassis. Dimensions in mm. +Y points forward.
part = "base"; // [base,drop,probe,hood,tof]
output = "solid"; // [solid,cut]
$fn = 96;
stock = 3;
tieWidth = 3.8;
axleY = -12;

module hole(x,y,d=3.3) { translate([x,y]) circle(d=d); }
module capsule(x,y,length,width,angle=0) {
    translate([x,y]) rotate(angle) hull()
      for (a=[-1,1]) translate([a*(length-width)/2,0]) circle(d=width);
}
module rounded(w,h,r=3) {
    hull() for (i=[-1,1],j=[-1,1]) translate([i*(w/2-r),j*(h/2-r)]) circle(r);
}
module clamp_edges(y) { // open outer edges for two reusable cable ties
    for (dy=[-30,6]) {
        capsule(48.5,y+dy,6,4);
    }
}
// Slots are measured end to end. The labels match the released drawing.
module base() {
    difference() {
        rounded(100,164,9);
        for (s=[-1,1]) scale([s,1]) {
            translate([53,axleY]) rounded(12,76,2.5);
            clamp_edges(axleY);
        }
        // A
        for (p=[[-35, 58], [35, 58]])
            hole(p[0],p[1],3.3);
        // B
        for (p=[[-29, 72], [29, 72]])
            hole(p[0],p[1],3.3);
        // C
        for (p=[[-12, -65], [12, -65]])
            capsule(p[0],p[1],12,3.4,90);
        // D
        for (p=[[-27.5, -42], [-27.5, -6], [27.5, -42], [27.5, -6]])
            capsule(p[0],p[1],7,3.8,90);
        // F
        for (p=[[-21, -12], [21, -12]])
            capsule(p[0],p[1],42,5,90);
        // G
        for (p=[[-12, -24], [-12, 0], [12, -24], [12, 0]])
            capsule(p[0],p[1],10,3.4,0);
        // H
        for (p=[[-14.5, -50.5], [-14.5, 18.5], [14.5, -50.5], [14.5, 18.5]])
            capsule(p[0],p[1],9,3.8,0);
        // J
        for (p=[[5, 22.5], [5, 44.5], [25, 22.5], [25, 44.5]])
            capsule(p[0],p[1],7,3.8,0);
        // K
        for (p=[[-26, 24.5], [-26, 45.5], [-15, 24.5], [-15, 45.5]])
            capsule(p[0],p[1],7,3.8,0);
        // L
        for (p=[[-12, 54], [-12, 62], [12, 54], [12, 62]])
            capsule(p[0],p[1],6,3.8,90);
        // M
        for (p=[[-32, -57], [-32, -72], [32, -57], [32, -72]])
            capsule(p[0],p[1],8,3.4,0);
        // N
        for (p=[[-16, 73], [16, 73]])
            hole(p[0],p[1],3.3);
    }
}
module drop() { // flat hanger, local Y is vertical from the bottom
    difference() {
        translate([0,21]) rounded(14,42,2);
        hole(0,37);
        capsule(0,9,14,3.4,90);
    }
}
module probe() { // horizontal carrier for perfboard; two hangers via angle brackets
    difference() {
        rounded(70,17,2);
        for(s=[-1,1]) {
            hole(s*29,0);
            capsule(s*19,0,7,3.2,90);
        }
        capsule(0,0,26,5);
    }
}
module hood() { // identical front/back shades; leave detector optical path open
    difference() {
        rounded(54,9,1.6);
        for(x=[-19,19]) capsule(x,1,6,tieWidth);
    }
}
module tof() { // pivot + tie-mounted board on small right-angle bracket
    difference() {
        rounded(22,22,3);
        hole(0,0);
        for(x=[-7,7]) capsule(x,0,12,tieWidth,90);
    }
}
module outline(name) {
    if (name=="base") base();
    else if (name=="drop") drop();
    else if (name=="probe") probe();
    else if (name=="hood") hood();
    else if (name=="tof") tof();
    else assert(false,"Unknown part");
}
if (output=="cut") outline(part);
else linear_extrude(stock) outline(part);

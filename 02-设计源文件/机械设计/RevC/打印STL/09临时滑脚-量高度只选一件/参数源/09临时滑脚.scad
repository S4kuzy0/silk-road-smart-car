// Rev C temporary centre skid. Print flat on the mounting face, then invert.
// Mount to the two original lower M3 standoffs, 24 mm on centre.
height = 23;
$fn = 72;

mount_thickness = 4.2;
mount_spacing = 24;
hole_d = 3.5;
foot_radius = 8.25;
dome_radius = 8.25;
contact_radius = 3;

assert(height >= 12 && height <= 34, "Specify measured mounting-face to floor, 12?34 mm");

module mounting_flange() {
    difference() {
        linear_extrude(mount_thickness)
            offset(r=2.6) square([37-5.2,17-5.2], center=true);
        for (x=[-mount_spacing/2,mount_spacing/2])
            translate([x,0,-0.02]) cylinder(d=hole_d,h=mount_thickness+0.04);
    }
}

module rounded_skid() {
    let(
        cap_top = sqrt(dome_radius*dome_radius-contact_radius*contact_radius),
        centre_z = height-cap_top,
        cap = [for (i=[0:24])
            let(drop=cap_top*i/24)
            [sqrt(dome_radius*dome_radius-drop*drop), centre_z+drop]
        ]
    )
    rotate_extrude()
        polygon(concat([[0,mount_thickness-0.05],[foot_radius,mount_thickness-0.05]],
                       cap,[[0,height]]));
}

union() {
    mounting_flange();
    rounded_skid();
}

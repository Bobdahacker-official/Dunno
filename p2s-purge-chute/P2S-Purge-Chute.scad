// Freestanding filament-waste catcher for the P2S rear outlet, millimetres.
// The high, narrow end of the ramp faces the printer. Print upright.
$fn = 96;
eps = .035;
width = 124;
depth = 132;
rim_z = 65;
peak_z = 106;
floor_z = 2.8;

module rounded(w,d,r) {
    offset(r=r) square([w-2*r,d-2*r],center=true);
}

module section(w,d,r,z,h=eps,x=0,y=0) {
    translate([x,y,z]) linear_extrude(h) rounded(w,d,r);
}

// Extrude a Y/Z profile across X.
module side_section(points,span) {
    multmatrix([[0,0,1,-span/2],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
        linear_extrude(span) polygon(points);
}

module shell_outer() {
    hull() {
        section(width-2.4,depth-2.4,10.8,0);
        section(width,depth,12,1.2);
        section(width,depth,12,rim_z-1.2);
        section(width-1.1,depth-1.1,11.5,rim_z-eps);
    }
}

module tray() {
    difference() {
        shell_outer();
        // Rounded lower transition keeps scraps out of acute corners.
        hull() {
            section(width-8,depth-8,9.8,floor_z);
            section(width-4.6,depth-4.6,9.4,floor_z+3.2);
            section(width-4.6,depth-4.6,9.4,rim_z+3);
        }
        // A gradual drop in the side walls toward the printer-facing edge.
        side_section([[-70,24],[-40,59],[-40,73],[-70,73]],width+4);
        // Two radius transitions form a wide hold-and-pour notch.
        translate([0,depth/2+1,67]) rotate([90,0,0]) linear_extrude(10)
            rounded(58,32,11);
    }
}

module ramp_skin() {
    hull() {
        section(119.1,4.4,2.1,floor_z-.15);
        section(118.5,4.0,1.95,24,eps,0,-14.4);
        section(111.8,4.0,1.95,80.6,eps,0,-47.15);
        section(110.2,3.5,1.72,peak_z-eps,eps,0,-63);
    }
}

module ramp_edges() {
    for (side=[-1,1])
        scale([side,1,1]) hull() {
            section(4.1,6.1,1.95,floor_z-.14,eps,56.0,1);
            section(4.0,6.1,1.9,24,eps,55.4,-13.2);
            section(3.65,6.1,1.77,79.4,eps,52.4,-46);
            section(3.55,5.2,1.72,peak_z-.38,eps,51.9,-61.35);
        }
}

module runner_braces() {
    // Triangular side gussets tie the sloped sheet to the floor.
    for (x=[-40,40])
        translate([x,0,0])
            side_section([[-30,2.64],[4.1,2.64],[-40.8,71.2],[-43.5,71.2]],2.8);
}

union() {
    tray();
    ramp_skin();
    ramp_edges();
    runner_braces();
}

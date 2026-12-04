// Quantz Enclosed B1 one-piece display shell, millimetres.
// Print in the authored orientation with its flat rear on the plate.
$fn = 96;
eps = .025;
front = 172;

module rounded(w,h,r) {
    offset(r=r) square([w-2*r,h-2*r],center=true);
}

module rounded_cut(w,h,r,z,hole_height=8,x=0,y=0) {
    translate([x,y,z]) linear_extrude(hole_height) rounded(w,h,r);
}

module front_plan(w,d,r) {
    half=w/2;
    polygon(concat(
        [[-half,0],[half,0]],
        [for (a=[0:2:90]) [half-r+r*cos(a),d-r+r*sin(a)]],
        [for (a=[90:2:180]) [-half+r+r*cos(a),d-r+r*sin(a)]]
    ));
}

module hull_envelope() {
    union() {
        intersection() {
            translate([0,5.2,0]) linear_extrude(front) rounded(144,163.6,4.8);
            rotate([90,0,0]) linear_extrude(194,center=true) front_plan(144,front,10);
        }
        // The continuous plinth gives the upright model a flat foot.
        intersection() {
            translate([0,-81.2,0]) linear_extrude(front-1.5) rounded(139,11.6,2.3);
            rotate([90,0,0]) linear_extrude(194,center=true) front_plan(139,front-1.5,8.5);
        }
    }
}

module chamber() {
    rounded_cut(136,163,8,3.1,120);
    // Transition gradually from the inner walls to the integrated front fascia.
    hull() {
        rounded_cut(136,163,8,122.9,eps);
        rounded_cut(106,106,6.5,front-1,eps,0,-13.5);
    }
    rounded_cut(106,106,6.5,front-1.02,3,0,-13.5);
}

module roof_opening() {
    // The two angled shoulders close a little at each layer toward the front.
    translate([0,89,0]) rotate([90,0,0]) linear_extrude(9.5)
        polygon([[-57,15],[57,15],[57,66],[4,122],[-4,122],[-57,66]]);
}

module side_wordmark() {
    translate([71.24,-8,83]) rotate([0,90,0]) linear_extrude(1.2)
        text("Quantz",size=7.7,font="DejaVu Sans:style=Bold",
             halign="center",valign="center");
}

scale(.75) difference() {
    hull_envelope();
    chamber();
    roof_opening();
    // Two shallow reveals in the single-filament face.
    rounded_cut(109,109,7.5,front-.60,2,0,-13.5);
    rounded_cut(53.5,32.5,4.8,front-2.1,5,18.0,62.6);
    rounded_cut(5.6,31.8,2.75,front-2.15,5,57.5,-12);
    side_wordmark();
}

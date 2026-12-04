// Quantz Enclosed B1 one-piece detailed display model, millimetres.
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

module side_vents() {
    translate([71.25,-65,42]) rotate([0,90,0])
        for (y=[-5,0,5]) translate([0,y,0])
            linear_extrude(1.2) rounded(32,2.15,1.06);
}

module cabinet() {
    difference() {
        hull_envelope();
        chamber();
        roof_opening();
        rounded_cut(109,109,7.5,front-.60,2,0,-13.5);
        rounded_cut(53.5,32.5,4.8,front-2.1,5,18.0,62.6);
        rounded_cut(5.6,31.8,2.75,front-2.15,5,57.5,-12);
        rounded_cut(110,1.1,.52,front-.53,2,0,43.0);
        side_wordmark();
        side_vents();
    }
}

module standing_axes() {
    // Physical relief on the rear of the chamber, with each guide tied into the back.
    for (x=[-32,32]) {
        translate([x,65,3.5]) rotate([90,0,0]) cylinder(d=6.2,h=129,$fn=48);
        for (y=[-56,55])
            rounded_cut(11,13,2.5,2.8,4,x,y);
    }
    translate([0,62,4.75]) rotate([90,0,0]) cylinder(d=5.1,h=119,$fn=48);
    for (y=[-49.85:5.0:57])
        translate([0,y,4.75]) rotate([90,0,0]) cylinder(d=6.15,h=1.28,$fn=48);
    difference() {
        rounded_cut(18,16,2.9,2.8,8.4,0,-58);
        for (x=[-5.4,5.4])
            translate([x,-58,10.4]) cylinder(d=2.2,h=3,$fn=36);
    }
}

module build_platform() {
    // Flat mounting start at the rear, radiused front corners and a pull tab.
    difference() {
        union() {
            translate([0,-38.1,2.95]) rotate([90,0,0]) linear_extrude(4.2)
                front_plan(87,135,5.0);
            translate([0,-37.1,2.95]) rotate([90,0,0]) linear_extrude(1.5)
                front_plan(83,132,4.8);
            translate([0,-38.0,132]) rotate([90,0,0]) linear_extrude(4.2)
                front_plan(18,10,3.2);
        }
        // Short engraved calibration marks at the front edge of the plate.
                linear_extrude(.42) rounded(.94,6,.46);
        for (x=[-20,-13,-6,1,8,15,22,29,36])
            translate([x,-37.1,125.4]) rotate([90,0,0])
                linear_extrude(.42) rounded(.94,6,.46);
    }
}

module bridge() {
    // The rear-down print grows this rail from both sides over 81 mm of depth.
    // The taper stays below 40 degrees from the print axis.
    for (side=[-1,1])
        scale([side,1,1]) translate([0,29.9,0]) rotate([90,0,0]) linear_extrude(5.3)
            polygon([[64.2,2.9],[70.6,2.9],[70.6,131],[-.45,131],
                     [-.45,119],[64.2,38]]);
    rounded_cut(122,3.2,1.20,127,5.5,0,28.2);
}

module fan_cut(cx,cy) {
    translate([cx,cy,150.25]) {
        difference() {
            cylinder(r=7.0,h=3);
            translate([0,0,-.05]) cylinder(r=6.15,h=3.1);
        }
        for (angle=[0:60:300]) rotate([0,0,angle]) hull() {
            translate([3.05,0,0]) cylinder(d=1.9,h=3,$fn=36);
            translate([4.65,0,0]) cylinder(d=1.9,h=3,$fn=36);
        }
    }
}

module head() {
    cx=9;
    difference() {
        union() {
            hull() {
                rounded_cut(13,3.9,1.6,125.5,eps,cx,27);
                rounded_cut(23,19,3.6,145.6,eps,cx,22);
            }
            rounded_cut(23,19,3.6,145.58,6.25,cx,22);
            // Fixed tapered nozzle below the fan housing.
            hull() {
                rounded_cut(7.4,3.7,1.6,139,eps,cx,18.5);
                rounded_cut(4.4,7.5,1.9,150.5,eps,cx,9.5);
            }
            rounded_cut(4.4,7.5,1.9,150.48,1.1,cx,9.5);
        }
        fan_cut(cx,22);
        for (x=[-8.5,8.5],y=[-6.2,6.2])
            translate([cx+x,22+y,151.02]) cylinder(d=1.8,h=2,$fn=36);
    }
}

module control_screen() {
    // A same-colour UI relief fused to the floor of the recessed display.
    translate([18,66.4,169.85]) linear_extrude(.75)
        text("READY",size=4.9,font="DejaVu Sans:style=Bold",halign="center",valign="center");
    for (i=[-1:1]) {
        x=18+13.15*i;
        rounded_cut(9.8,4.15,1.45,169.85,.72,x,57.3);
    }
    rounded_cut(32.5,1.45,.70,169.85,.67,18,51.7);
}

scale(.75) union() {
    cabinet();
    standing_axes();
    build_platform();
    bridge();
    head();
    control_screen();
}

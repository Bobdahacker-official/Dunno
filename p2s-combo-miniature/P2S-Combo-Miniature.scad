// Bambu Lab P2S Combo desk replica. Camera-facing parts are open relief for one-colour printing.
// Dimensions in millimetres. Print in this orientation, with the rear on the plate.
$fn=64;
eps=.035;
cab_w=98;
cab_d=101.5;
cab_h=119.5;
ams_w=93;
ams_d=70;
ams_h=56.5;

module rr(w,h,r) {
    offset(r=r) square([w-2*r,h-2*r],center=true);
}

module patch(w,h,r,z,t=eps,x=0,y=0) {
    translate([x,y,z]) linear_extrude(t) rr(w,h,r);
}

module xz_outline(w,d,r) {
    x=w/2;
    polygon(concat([[-x,0],[x,0]],
        [for(a=[0:3:90]) [x-r+r*cos(a),d-r+r*sin(a)]],
        [for(a=[90:3:180]) [-x+r+r*cos(a),d-r+r*sin(a)]]));
}

// Convert a polygon in Y/depth coordinates into a body along X.
module x_section(points,width,center=0) {
    multmatrix([[0,0,1,center-width/2],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
        linear_extrude(width) polygon(points);
}

function secant(points,i) = (points[i+1][0]-points[i][0])/(points[i+1][1]-points[i][1]);
function tangent(points,i) =
    i==0 ? secant(points,0) :
    i==len(points)-1 ? secant(points,i-1) :
    let(a=secant(points,i-1),b=secant(points,i)) a*b>0 ? 2*a*b/(a+b) : 0;

function interpolate(points,i,t) =
    let(a=points[i],b=points[i+1],d=b[1]-a[1],t2=t*t,t3=t2*t)
    [(2*t3-3*t2+1)*a[0]+(t3-2*t2+t)*d*tangent(points,i)
      +(-2*t3+3*t2)*b[0]+(t3-t2)*d*tangent(points,i+1),a[1]+t*d];

function fine_curve(points,steps=8) =
    concat([for (i=[0:len(points)-2],j=[0:steps-1]) interpolate(points,i,j/steps)],
           [points[len(points)-1]]);

// Two rounds of corner cutting round the small spool faces and rim edges.
function rounded_profile(points,iterations) =
    iterations<=0 ? points :
    rounded_profile([for(i=[0:len(points)-1],j=[.25,.75])
        points[i]*(1-j)+points[(i+1)%len(points)]*j],iterations-1);

module front_panel(w,h,d,r,ystart=0) {
    intersection() {
        patch(w,h,r,0,d,0,ystart+h/2);
        rotate([90,0,0]) linear_extrude(2*(cab_h+ams_h+2),center=true)
            xz_outline(w,d,r);
    }
}

module letters(word,sz,x,y,z,t=.45) {
    translate([x,y,z]) linear_extrude(t)
        text(word,size=sz,font="DejaVu Sans:style=Bold",halign="center",valign="center");
}

module cut_frame(w,h,r,z,t,x=0,y=0,line=.65) {
    translate([x,y,z]) linear_extrude(t) difference() {
        rr(w,h,r);
        rr(w-line*2,h-line*2,max(.28,r-line));
    }
}

module chamber() {
    patch(92.2,110,5.3,2.35,69.7,0,59.8);
    hull() {
        patch(92.2,110,5.3,72.02,eps,0,59.8);
        patch(79.4,85.5,3.3,cab_d-1,eps,0,52.75);
    }
    patch(79.4,85.5,3.3,cab_d-1.02,3.8,0,52.75);
}

module rear_relief() {
    // Shallow outlines save the large flat contact surface on the build plate.
    cut_frame(11.6,18.2,1.85,-.05,.74,18.9,47.5,.66);
    cut_frame(6.9,9.0,1.3,-.05,.64,-37.5,13.2,.66);
    cut_frame(17.5,9.8,1.7,-.05,.63,1,83,.68);
    for(y=[40:2.05:57])
        patch(7.0,.73,.345,-.04,.54,31.6,y);
    for(x=[-36,34],y=[69,100])
        translate([x,y,-.04]) cylinder(d=1.28,h=.68,$fn=32);
}

module cabinet_shell() {
    difference() {
        union() {
            front_panel(cab_w,cab_h-1.8,cab_d,4.9,1.8);
            front_panel(96.2,4.8,100.6,2.1);
        }
        chamber();
        // Recessed bead shows the door perimeter, including the glass seat.
        patch(81.5,87.15,4.1,cab_d-.63,2.0,0,52.75);
        for (side=[-1,1]) {
            // Lift recess and air inlet on each lower side.
            x_section([[-.01,34],[-.01,69],[5.65,64.2],[5.65,40.0]],
                      3.3,side*48.8);
        }
        translate([48.32,55.2,53]) rotate([0,90,0]) linear_extrude(1.0)
            text("Bambu Lab",size=4.45,font="DejaVu Sans:style=Bold",halign="center",valign="center");
        for (y=[8.0:2.0:16])
            translate([48.35,y,31]) rotate([0,90,0]) linear_extrude(.9)
                rr(12.4,.92,.44);
        scale([-1,1,1]) rear_relief();
    }
}

module screen() {
    difference() {
        hull() {
            patch(29.7,12,2.4,91.6,eps,-24.4,109.6);
            patch(33.8,20.1,2.6,103.04,eps,-23.6,111.6);
            patch(33,19.4,2.5,104.65,eps,-23.6,111.55);
        }
        patch(29,15.4,1.8,103.9,2.0,-23.6,111.55);
    }
    // Simple original display marks cast a shadow in one colour.
    letters("P2S",3.4,-24.1,114.0,103.86,.45);
    for (j=[-1:1]) patch(5.1,2.25,.9,103.85,.43,-23.6+j*6.9,109.4);
}

module small_pull() {
    hull() {
        patch(4.2,2.9,1.25,97.6,eps,42.8,59);
        patch(8.4,3.35,1.53,102.45,1.1,41.85,59);
    }
    for(y=[19,86])
        patch(1.5,4.5,.72,100.85,1.08,-41.35,y);
}

module vertical_guides() {
    for(x=[-31,31]) translate([x,93,2.85]) rotate([90,0,0])
        cylinder(d=3.65,h=83,$fn=42);
    translate([0,94,3.3]) rotate([90,0,0]) cylinder(d=2.9,h=84,$fn=42);
    for (y=[14.1:4.8:89]) translate([0,y,3.3]) rotate([90,0,0])
        cylinder(d=3.62,h=.95,$fn=42);
}

module heatbed() {
    union() {
        translate([0,34.0,2.15]) rotate([90,0,0]) linear_extrude(3.15)
            xz_outline(65.8,85,3.5);
        translate([0,34.70,2.15]) rotate([90,0,0]) linear_extrude(1.05)
            xz_outline(64.0,84,2.6);
        translate([0,34.35,84.7]) rotate([90,0,0]) linear_extrude(2.2)
            xz_outline(12,5.4,1.9);
    }
}

module motion_bridge() {
    for(side=[-1,1]) scale([side,1,1])
        translate([0,88.0,0]) rotate([90,0,0]) linear_extrude(3.65)
            polygon([[42.5,2.22],[47.7,2.22],[47.7,81],[-.45,81],[-.45,70],[42.5,19]]);
    patch(83,2.4,1.07,79.2,3.1,0,86.1);
}

module nozzle_body() {
    difference() {
        union() {
            hull() {
                patch(9.2,3.0,1.16,77.4,eps,6.5,86.2);
                patch(13,13.6,2.1,88.2,eps,6.5,81.7);
                patch(13,13.6,2.1,92.0,eps,6.5,81.7);
            }
            hull() {
                patch(4.8,3,1.1,83.3,eps,6.5,81.7);
                patch(2.65,5.3,1.0,91.12,.85,6.5,73.9);
            }
        }
        translate([6.5,82.8,91.05]) difference() {
            cylinder(d=8.3,h=2.0);
            translate([0,0,-.1]) cylinder(d=7.0,h=2.1);
        }
        translate([6.5,82.8,91.07])
            for(a=[0:60:300]) rotate([0,0,a]) hull() {
                translate([1.4,0,0]) cylinder(d=.86,h=1.7,$fn=32);
                translate([2.64,0,0]) cylinder(d=.86,h=1.7,$fn=32);
            }
    }
}

module ams_envelope() {
    lid=[[163.0,0],[164.6,2.9],[167.0,7.3],[169.7,12.8],
         [172.8,20],[175.07,27.5],[176.0,34.4],[176.0,42.0],
         [175.34,49.5],[173.25,56.4],[169.95,62.2],[165.3,67.1],
         [161.35,ams_d]];
    intersection() {
        x_section(concat([[119.05,0]],fine_curve(lid),[[125.3,ams_d],[119.05,66]]),ams_w);
        rotate([90,0,0]) linear_extrude(2*(cab_h+ams_h+2),center=true)
            xz_outline(ams_w,ams_d,3.5);
    }
}

module filament_spool(cx) {
    // Curved spool faces are attached to the rear of the miniature.
    chamber_profile=[[147.65,1.95],[152.35,1.95],[158.9,24],[160.65,34.5],[160.65,48.5],
        [159.6,54.9],[156.95,60.0],[153.0,63.4],[150.0,64.3],
        [147.0,63.4],[143.05,60.0],[140.4,54.9],[139.35,48.5],[139.35,34.5],[141.1,24]];
    flange=[[147.1,1.9],[152.9,1.9],[159.6,24],[161.02,35],[161.02,49.3],
        [160.0,55.9],[157.18,61.25],[153.3,64.64],[150.0,65.3],
        [146.7,64.64],[142.82,61.25],[140.0,55.9],[138.98,49.3],[138.98,35],[140.4,24]];
    x_section(rounded_profile(chamber_profile,3),14.5,cx);
    for(x=[cx-7.5,cx+7.5]) x_section(rounded_profile(flange,3),1.1,x);
}

module feeder() {
    difference() {
        ams_envelope();
        patch(83.4,20.9,3.34,2.2,70.2,0,148.55);
        for(x=[-30.6,-10.2,10.2,30.6])
            patch(11.5,5.8,1.7,68.92,2.3,x,132.0);
        letters("AMS 2 PRO",2.65,0,124.9,69.36,1.5);
    }
    for(x=[-30.6,-10.2,10.2,30.6]) filament_spool(x);
}

union() {
    cabinet_shell();
    screen();
    small_pull();
    letters("P2S",3.65,28.4,109.4,101.32,.65);
    vertical_guides();
    heatbed();
    motion_bridge();
    nozzle_body();
    feeder();
}

// XL detail edition. One connected body at 140 percent of the original miniature.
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

module embossed_slot_path(points,diameter,depth) {
    for (i=[0:len(points)-2]) hull() {
        translate([points[i][0],points[i][1],-.045]) cylinder(d=diameter,h=depth,$fn=28);
        translate([points[i+1][0],points[i+1][1],-.045]) cylinder(d=diameter,h=depth,$fn=28);
    }
}

module rear_relief() {
    // Engrave openings on the rear so the broad print footprint stays flat.
    cut_frame(11.6,18.2,1.85,-.05,.84,18.9,47.5,.76);
    for (y=[39.6:1.68:55.5])
        patch(7.6,.8,.37,-.05,.62,31.55,y);
    patch(10.3,3.05,1.06,-.045,.58,18.9,57.85);
    cut_frame(6.9,9.0,1.3,-.05,.74,-37.5,13.2,.66);
    for (x=[-38.75,-36.25]) patch(.74,3.6,.35,-.045,.62,x,12.45);
    cut_frame(17.5,9.8,1.7,-.05,.73,1,83,.76);
    for(x=[-3.0,4.6]) {
        patch(4.35,3.18,.69,-.05,.53,x,83.85);
        patch(.79,1.32,.35,-.05,.80,x,83.85);
    }
    for(x=[-37.1,35.7],y=[69,100])
        translate([x,y,-.04]) cylinder(d=1.32,h=.68,$fn=32);
    cut_frame(55.0,9.55,1.65,-.05,.56,0,20.1,.61);
    for(y=[17.6:1.70:22.9])
        patch(19.6,.68,.32,-.04,.64,6.4,y);
    // Tube and connector detail is engraved instead of projecting from the print bed.
    embossed_slot_path([[6.6,87.45],[8.5,91.55],[13,94.25],[24.1,98.0],
        [29.0,104.2],[29.8,113.1],[26.55,120.2],[21.0,123.9],[16.8,127.1]],1.10,.67);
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
        // Shadow line behind the top cover and the lower side access.
        for (side=[-1,1]) scale([side,1,1]) {
            translate([48.60,115.91,49]) rotate([0,90,0]) linear_extrude(.75)
                rr(83.3,.83,.37);
            translate([48.50,9.2,53.1]) rotate([0,90,0]) linear_extrude(.83)
                difference() { rr(17.3,3.05,1.46); rr(15.75,1.45,.69); }
        }
        patch(82.0,.72,.34,101.02,1.37,0,97.7);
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
        patch(6.65,1.21,.55,103.98,1.9,-23,120.05);
    }
    // Original readable relief controls recessed within the frame.
    letters("READY",2.73,-20.25,114.30,103.85,.47);
    patch(.73,9.8,.35,103.86,.40,-32.55,111.25);
    for (y=[108.80,111.25,113.70])
        translate([-34.65,y,103.86]) cylinder(d=1.32,h=.43,$fn=28);
    for (j=[-1:1]) patch(4.45,1.47,.67,103.86,.46,-21.5+j*6.45,108.55);
    patch(18.45,.68,.32,103.86,.40,-21.5,106.55);
}

module small_pull() {
    hull() {
        patch(4.2,2.9,1.25,97.6,eps,42.8,59);
        patch(8.4,3.35,1.53,102.45,1.1,41.85,59);
    }
    for(y=[19,86])
        patch(1.5,4.5,.72,100.85,1.08,-41.35,y);
}

module bezel_fasteners() {
    // Slot reliefs remain legible using the 0.4 mm nozzle.
    for(x=[-42.0,42.0],y=[14.1,92.6])
        difference() {
            translate([x,y,101.19]) cylinder(d=1.83,h=.62,$fn=36);
            patch(1.35,.49,.222,101.56,.60,x,y);
        }
}

module vertical_guides() {
    for(x=[-31,31]) {
        translate([x,93,2.85]) rotate([90,0,0]) cylinder(d=3.65,h=83,$fn=42);
        for (y=[16.3,89.2]) {
            patch(6.05,5.3,1.35,2.20,3.52,x,y);
        }
    }
    translate([0,94,3.3]) rotate([90,0,0]) cylinder(d=2.9,h=84,$fn=42);
    for (y=[14.1:4.8:89]) translate([0,y,3.3]) rotate([90,0,0])
        cylinder(d=3.62,h=.95,$fn=42);
    patch(9.4,7.65,2.0,2.25,4.95,0,12.6);
}

module heatbed() {
    difference() {
        union() {
            translate([0,34.0,2.15]) rotate([90,0,0]) linear_extrude(3.15)
                xz_outline(65.8,85,3.5);
            translate([0,34.70,2.15]) rotate([90,0,0]) linear_extrude(1.05)
                xz_outline(64.0,84,2.6);
            translate([0,34.35,84.7]) rotate([90,0,0]) linear_extrude(2.2)
                xz_outline(12,5.4,1.9);
        }
        translate([0,34.79,45.35]) rotate([90,0,0]) linear_extrude(.49)
            difference() { rr(58.3,72.1,2.60); rr(57.05,70.85,2.0); }
        for(x=[-25.5,25.5],z=[16.8,75.9])
            translate([x,34.77,z]) rotate([90,0,0]) cylinder(d=1.48,h=.59,$fn=28);
        for(x=[-10.5:-5.25:-26.3]) translate([x,34.78,78.9]) rotate([90,0,0])
            linear_extrude(.4) rr(.82,3.1,.35);
    }
}

module motion_bridge() {
    for(side=[-1,1]) scale([side,1,1])
        translate([0,88.0,0]) rotate([90,0,0]) linear_extrude(3.65)
            polygon([[42.5,2.22],[47.7,2.22],[47.7,81],[-.45,81],[-.45,70],[42.5,19]]);
    difference() {
        patch(83,2.4,1.07,79.2,3.1,0,86.1);
        patch(80,.62,.29,81.80,1.1,0,86.18);
    }
    for(x=[-35.4,35.4]) patch(6.43,3.18,1.24,80.17,2.45,x,85.6);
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
        for (x=[-4.92,4.92],y=[-4.43,4.21])
            translate([6.5+x,81.7+y,91.32]) cylinder(d=1.03,h=1.18,$fn=28);
        patch(6.1,.51,.245,91.40,1.02,6.5,76.68);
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
    winds=[[142.03,57.59],[144.54,61.37],[147.08,63.24],[150,64.18],
        [152.92,63.24],[155.46,61.37],[157.97,57.59]];
    difference() {
        x_section(rounded_profile(chamber_profile,3),14.5,cx);
        for(off=[-4.8,-2.4,0,2.4,4.8])
            x_section(concat([for(p=winds) [p[0],p[1]+1.28]],
                             [for(i=[len(winds)-1:-1:0]) [winds[i][0],winds[i][1]-.58]]),
                      .47,cx+off);
    }
    for(x=[cx-7.5,cx+7.5]) x_section(rounded_profile(flange,3),1.1,x);
}

module feeder() {
    difference() {
        ams_envelope();
        patch(83.4,20.9,3.34,2.2,70.2,0,148.55);
        for(x=[-30.6,-10.2,10.2,30.6])
            patch(11.5,5.8,1.7,68.92,2.3,x,132.0);
        letters("AMS 2 PRO",2.65,0,124.9,69.36,1.5);
        for (side=[-1,1]) scale([side,1,1]) {
            translate([45.96,138.72,34]) rotate([0,90,0]) linear_extrude(.85)
                rr(60.75,.76,.357);
            translate([45.98,135.03,17.55]) rotate([0,90,0]) linear_extrude(.83)
                rr(7.5,3.22,1.33);
        }
        scale([-1,1,1]) {
            cut_frame(12.6,4.95,1.45,-.05,.73,16.8,127.1,.71);
            for(x=[14.3,16.8,19.3]) patch(1.06,1.81,.50,-.05,.57,x,127.1);
            for(x=[-39,-34.8,32.8,37])
                patch(2.8,8.12,1.3,-.05,.69,x,129.4);
        }
    }
    for(i=[0:3]) {
        x=-30.6+i*20.4;
        filament_spool(x);
        hull() {
            patch(8.60,2.99,1.38,68.82,eps,x,131.45);
            patch(7.62,2.69,1.21,69.69,eps,x,131.72);
        }
        letters(str(i+1),2.16,x,131.70,69.67,.44);
    }
}

scale(1.4) union() {
    cabinet_shell();
    screen();
    small_pull();
    bezel_fasteners();
    letters("P2S",3.65,28.4,109.4,101.32,.65);
    vertical_guides();
    heatbed();
    motion_bridge();
    nozzle_body();
    feeder();
}

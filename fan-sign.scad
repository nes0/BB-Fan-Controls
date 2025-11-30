/*
 * Fan on indicator
 *
 * This replaces the plastic outer trim ring of a 120 mm diameter
 * LED puck light.
 */

$fn=200;

module legend() {
    translate([-5,0])
        text("Fan", size=42, font="Bangers", halign="center");

    translate([0,-45])
        text("ON!", size=42, font="Bangers", halign="center");    
}


difference() {
    union () {
        cylinder(d1=136, d2=120,h=24);

        for(i = [30:60:360]) {
            rotate(i) translate([0,127/2,0]) intersection() {
                cylinder(d=12,h=20);
                hull() {
                    translate([-10,-8,0]) cube([20,1,25]);
                    translate([-10,5,0]) cube([20,1,10]);
                }
            }
        }
        
        rotate([0,0,45]) translate([0,-118/2,4]) 
            rotate([90,0,0]) cylinder(d1=20, d2=13, h=8);
    }

    rotate([0,0,45]) translate([0,-118/2,5]) rotate([90,0,0]) {
        cylinder(d=8, h=10);
        translate([0,0,9])
            cylinder(d1=8,d2=9,h=1.1);
    }
    translate([0,0,-10]) cylinder(d=150,h=10);
        
    difference() {
        cylinder(d=119,h=22+1);
        for(i = [0:3]) {
            rotate(i*120) translate([0,118/2+1.5,0])
                cylinder(d1=0,d2=6,h=22-9.5);
        }
    }

    translate([0,0,23]) linear_extrude(10) difference() {
        legend();
        offset(-1) legend();
    }
    
    * linear_extrude(h=23) intersection() {
        legend();
        union() for(i = [0:54/4]) {
            r = i * 4;
            c = (2 * PI * r);
            f = round(c / 4);
            for(j = [0: 360 / f: 360]) {
                rotate(j) translate([0,i*4,0])
                    square(3, center=true);
            }
        }
    }
    
    for(i = [30:60:360]) {
        rotate(i) translate([0,127/2,0]) {
            translate([0,0,10]) cylinder(d=8,h=30);
            translate([0,0,8]) cylinder(d1=3.5,d2=8,h=2);
            cylinder(d=3.5,h=30);
        }
    }
    
    for(i = [-20:4:20]) {
        translate([i-1, -100, 3]) cube([2,200,10]);
    }
}

color("grey") translate([0,0,22]) {
    linear_extrude(2) difference() {
        legend(); 
        offset(-1) legend();
    }
    linear_extrude(1) difference() {
        circle(d=119);
        legend();
    }
}

* mirror([1,0,0]) {
    linear_extrude(1.6) offset(-1.2) legend();
}

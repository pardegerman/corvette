$fn = 50;

use <lib/shapes.scad>
use <lib/mounting_holes.scad>
use <lib/small_flip_switch.scad>
use <lib/led.scad>

radius = 33.9;
rear_hole_radius = 25;

plate_thickness = 4;
spacer_thickness = 20;

module marking(text, depth = 0.4) {
    font_size = 6;
    font = "Corbel:style=Bold";
    translate([0, 0, -depth]) linear_extrude(depth) {
        text(text, size=font_size, halign="center", valign="center", font=font);
    }
}

module front_plate(offset_angle = 45) {
    difference() {
        union() {
            linear_extrude(plate_thickness) base_plate(radius);
            
            // Switch "islands"
            translate([0, 0, plate_thickness]) {
                translate([-10, 8, 0]) cylinder(3.5, 22/2, 18/2);
                translate([ 10, 8, 0]) cylinder(3.5, 22/2, 18/2);
            }
        }

        
        // Mounting holes
        mounting_holes(radius, plate_thickness, offset_angle = offset_angle);

        // Holes for switches
        translate([0, 0, 2]) {
            translate([-10, 8, 0]) small_flip_switch();
            translate([ 10, 8, 0]) small_flip_switch();
        }
    }
}

module rear_plate(offset_angle = 45) {
    difference() {
        linear_extrude(plate_thickness) base_plate(radius + 2);
        
        // Mounting_holes
        mounting_holes(rear_hole_radius, plate_thickness, offset_angle = offset_angle);
        
        // LED cutout
        translate([0, 8, 0]) led3mm_cutout();        
    }
}

module spacer(radius, offset_angle = 45) {
    difference() {
        union() {
            linear_extrude(spacer_thickness) mounting_spacer(radius);
            mounting_hole_reinforcements(radius, spacer_thickness, offset_angle = offset_angle);
        }
        
        mounting_holes(radius, spacer_thickness, offset_angle = offset_angle, recessed = false);
    }
}

// Front cup holder
translate([-40,-40, 0]) front_plate(offset_angle = 80);
translate([-40,-50, plate_thickness+0.2]) union() {
    translate([-10, 0, 0]) marking("IGN");
    translate([ 10, 0, 0]) marking("FAN");
}
translate([-40, 40, 0]) spacer(radius, offset_angle = 80);

// Rear cup holder
translate([ 40,-40, 0]) rear_plate();
translate([ 40,-40, plate_thickness+0.2]) {
    translate([0, -4, 0]) marking("KEY");
}
translate([ 40, 40, 0]) spacer(rear_hole_radius);

$fn = 50;

use <lib/cup_holder.scad>
use <lib/small_flip_switch.scad>
use <lib/led.scad>

plate_thickness = 2;
spacer_thickness = 20;

module marking(text, depth = 0.4) {
    font_size = 6;
    font = "Corbel:style=Bold";
    translate([0, 0, -depth]) linear_extrude(depth) {
        text(text, size=font_size, halign="center", valign="center", font=font);
    }
}

intersection() {
    cup_holder();
    
    union() {
        // Main plate
        linear_extrude(plate_thickness) square([77, 230]);
        
        // Support
        translate([0, 0, -12]) linear_extrude(12) square([77, 230]);
    }
}
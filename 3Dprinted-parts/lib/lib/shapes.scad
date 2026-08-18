
module base_plate(radius) {
    cut = 0.77*radius;

    difference() {
        circle(radius);
        translate([(radius+cut),0,0]) square(2*radius, true);
    }
}

module mounting_spacer(radius, offset_angle = 0, num_holes = 3, width = 5) {
    difference() {
        base_plate(radius);
        offset(-width) base_plate(radius);
    }
}

module rounded_square(size, radius = 2, center = false) {
    width = size[0];
    length = size[1];
    
    // Calculate the offset based on the center argument
    // If center is true, we shift by half the width/length in the negative direction
    shift = center ? [-width/2, -length/2, 0] : [0, 0, 0];

    translate(shift) {
        hull() {
            translate([radius, radius, 0]) 
                circle(r = radius);
            translate([width - radius, radius, 0]) 
                circle(r = radius);
            translate([radius, length - radius, 0]) 
                circle(r = radius);
            translate([width - radius, length - radius, 0]) 
                circle(r = radius);
        }
    }
}

// Examples:
// rounded_square([20, 10], radius = 3, center = false); // Bottom-left at origin
// translate([30, 0, 0]) rounded_square([20, 10], radius = 3, center = true); // Centered on origin

module cup_holder_plate() {
    size = [77, 230];
    corner_size = [22, 22];
    
    difference() {
        rounded_square(size, 6);
        
        rounded_square(corner_size, 4, true);
        translate([0,  size[1], 0]) rounded_square(corner_size, 4, true);
    }
}

module start_button() {
    height = 19;
    diameter = [35, 32];
    union() {
        cylinder(h = 19, d1 = 34, d2 = 32);
        translate([0, 0, 19]) sphere(d = 32);
        translate([-7, 0, -10]) cube([66, 80, 20], center = true);
        translate([0, -26, 10]) cube([80, 20, 80], center = true);
    }
}

$fn = 64;
difference() {
    union() {
        linear_extrude(2) cup_holder_plate();
        *translate([37, 210, -10]) cube([50, 50, 20], center = true);
    }
    
    #translate([37, 225, -2]) {
        rotate([75, 0, 0]) union() {
            start_button();
        }
    }    
}
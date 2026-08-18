
use <lib/shapes.scad>

module license_plate(thickness = 2.54, without_border = false) {
    width = 301;
    height = 113;
    corner_radius = 9.5;
    border_width = 6.5;
    
    size = without_border ?
        [width - 2*border_width, height - 2*border_width] :
        [width, height];

    linear_extrude(thickness) {
        rounded_square(size, corner_radius, true);
    }
}

module us_license_plate(thickness = 1.016) {
    width = 305; // 12"
    height = 152; // 6"
    corner_radius = 14;

    linear_extrude(thickness) {
        rounded_square([width, height], corner_radius, true);
    }
}

module frame() {
    width = 311.15; // 12.25"
    height = 158.75; // 6.25"
    corner_radius = 5;
    thickness = 5;

    frame_width = 7;
    size = [width, height];
    inner_size = [width - 2*frame_width, height - 2*frame_width];
    linear_extrude(thickness) {
        difference() {
            rounded_square(size, corner_radius, true);
            rounded_square(inner_size, corner_radius, true);
        }
    }
}

module holder() {
    module screw() {
        cylinder(h = 10, d = 5, center = true);
        translate([0, 0, 7]) cylinder(h = 10, d = 10, center = true);
    }
    
    module tab() {
        linear_extrude(3) {
            square([6, 14], center = true);
            translate([0, 7, 0]) circle(3);
        }
    }
    
    difference() {
        // A thicker version of the US plate
        us_license_plate(4);
        
        // Cut away a hole so that the swedish plate is visible
        license_plate(10, true);
        
        // Screw holes
        translate([-89,  60, 0]) screw();
        translate([ 89,  60, 0]) screw();
        translate([ 89, -60, 0]) screw();
        translate([-89, -60, 0]) screw();
        
        // Tab cutouts
        translate([-90, -78, 0]) tab();
        translate([ 90, -78, 0]) tab();
    }
}

difference() {
    holder();
    
    license_plate();
}

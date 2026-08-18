
module cup_holder() {
    corner_radius = 6;
    
    difference() {
        union() {
            // Main section
            linear_extrude(19) hull() {
                // Top corners
                translate([ 0,  0,  0]) square(1);
                translate([62,  0,  0]) square(1);
                translate([62, 184, 0]) square(1);
                translate([ 0, 184, 0]) square(1);
            }
            
            // Front compartment where the cigarette lighter is
            hull() {
                // Top corners
                translate([62, 184, 18]) cube([1, 1, 1]);
                translate([ 0, 184, 18]) cube([1, 1, 1]);
                translate([62, 229, 18]) cube([1, 1, 1]);
                translate([ 0, 229, 18]) cube([1, 1, 1]);
                
                // Bottom
                translate([62, 184,   0]) cube([1, 1, 1]);
                translate([ 0, 184,   0]) cube([1, 1, 1]);
                translate([62, 218, -12]) cube([1, 1, 1]);
                translate([ 0, 218, -12]) cube([1, 1, 1]);
            }
            
            // Right section next to cupholders
            translate([63, 0, -31]) linear_extrude(50) hull() {
                // Top corners
                translate([ 0, 0, 0]) square(1);
                translate([14-corner_radius, corner_radius, 0]) circle(corner_radius);
                translate([14-corner_radius, 229-corner_radius, 0]) circle(corner_radius);
                translate([ 0, 228, 0]) square(1);
            }
            
            // Cup holders
            translate([34,  45, -31]) cylinder(h = 31, d = 68);
            translate([34, 131, -31]) cylinder(h = 31, d = 68);
        }
        
        // Corner cut aways
        translate([0, 0, -30]) linear_extrude(60) {
            hull() {
                translate([ 0,  0, 0]) square(1);
                translate([11,  0, 0]) square(1);
                translate([12-corner_radius, 12-corner_radius, 0]) circle(corner_radius);
                translate([ 0,  11, 0]) square(1);
            }
            hull() {
                translate([ 0, 215, 0]) square(1);
                translate([12-corner_radius, 215+corner_radius, 0]) circle(corner_radius);
                translate([11, 229, 0]) square(1);
                translate([ 0, 229, 0]) square(1);
            }
        }
    }
}

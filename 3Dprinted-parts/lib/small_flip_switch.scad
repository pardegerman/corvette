
module small_flip_switch() {
    // Main body
    translate([0, 0, -14/2]) cube([12.2, 26.2, 14], center = true);
    
    // Connectors
    translate([0, 0, -17]) {
        for (i = [-1, 0, 1]) {
            translate([0, 7*i, 0]) cube([6, 1, 10], center = true);
        }
    }
    
    // Screw insert
    cylinder(h = 12, r = 12/2);
    
    // Hat
    translate([0, 0, 10]) rotate([10, 0, 0]) cylinder(h = 29, r = 7.5/2);
    
    // Spacer
    translate([0, 0, -2.5]) cylinder(h = 5, r = 18/2);

    // Nut
    translate([0, 0, 6.5]) cylinder(h = 5, r = 18/2);
  
}

// Lenovo M93/M82 Tiny PC Wall Mount
// Follows CLAUDE.md conventions

/**
 * Coordinate System (print orientation):
 *   X = Rack width  (positive = right when facing rack front)
 *   Y = Rack height (positive = up in use orientation; along bed Y in print)
 *   Z = Rack depth  (positive = toward back; upward in print orientation)
 *
 * Origin: Front-bottom-left corner of rack outer shell
 * Z=0 is the front face, placed on the build plate
 */

// --- Variables ---
rack_pc_width_mm = 179;
rack_pc_height_mm = 182;
rack_pc_depth_mm = 34.5;

wall_thickness_mm = 5;
flange_width_mm = 30; 
screw_hole_diameter_mm = 5;
screw_head_diameter_mm = 10;

outer_width_mm = rack_pc_width_mm + (2 * wall_thickness_mm);
outer_height_mm = rack_pc_height_mm + wall_thickness_mm; 
outer_depth_mm = rack_pc_depth_mm + wall_thickness_mm; // Only front wall, no back wall

$fn = 64;

module lenovo_wall_mount() {
    difference() {
        union() {
            // Main body (front face + left/right/bottom walls)
            cube([outer_width_mm, outer_height_mm, outer_depth_mm]);
            
            // Left flange with 45 degree support
            hull() {
                translate([0, 0, outer_depth_mm - wall_thickness_mm])
                    cube([0.1, outer_height_mm, wall_thickness_mm]);
                translate([-flange_width_mm, 0, outer_depth_mm - wall_thickness_mm])
                    cube([flange_width_mm, outer_height_mm, wall_thickness_mm]);
                translate([0, 0, outer_depth_mm - wall_thickness_mm - flange_width_mm])
                    cube([0.1, outer_height_mm, 0.1]);
            }
            
            // Right flange with 45 degree support
            hull() {
                translate([outer_width_mm, 0, outer_depth_mm - wall_thickness_mm])
                    cube([0.1, outer_height_mm, wall_thickness_mm]);
                translate([outer_width_mm, 0, outer_depth_mm - wall_thickness_mm])
                    cube([flange_width_mm, outer_height_mm, wall_thickness_mm]);
                translate([outer_width_mm, 0, outer_depth_mm - wall_thickness_mm - flange_width_mm])
                    cube([0.1, outer_height_mm, 0.1]);
            }
        }
        
        // --- Subtractions ---
        // 1. PC Cavity (open at top and back)
        translate([wall_thickness_mm, wall_thickness_mm, wall_thickness_mm])
            cube([rack_pc_width_mm, outer_height_mm + 1, rack_pc_depth_mm + 1]);
            
        // 2. Large cutout in front face (Z=0)
        translate([wall_thickness_mm + 15, wall_thickness_mm + 15, -1])
            cube([rack_pc_width_mm - 30, rack_pc_height_mm - 15, wall_thickness_mm + 2]);
            
        // 3. Cutout at bottom for ports/ventilation
        translate([wall_thickness_mm + 20, -1, wall_thickness_mm - 1])
            cube([rack_pc_width_mm - 40, wall_thickness_mm + 2, rack_pc_depth_mm + 2]);
            
        // 4. Screw holes in left flange
        for (y = [20, outer_height_mm/2, outer_height_mm - 20]) {
            translate([-flange_width_mm/2, y, -1]) {
                cylinder(h=outer_depth_mm + 2, d=screw_hole_diameter_mm);
                cylinder(h=outer_depth_mm - wall_thickness_mm + 1, d=screw_head_diameter_mm);
                translate([0, 0, outer_depth_mm - wall_thickness_mm + 1])
                    cylinder(h=(screw_head_diameter_mm - screw_hole_diameter_mm)/2, d1=screw_head_diameter_mm, d2=screw_hole_diameter_mm);
            }
        }
        
        // 5. Screw holes in right flange
        for (y = [20, outer_height_mm/2, outer_height_mm - 20]) {
            translate([outer_width_mm + flange_width_mm/2, y, -1]) {
                cylinder(h=outer_depth_mm + 2, d=screw_hole_diameter_mm);
                cylinder(h=outer_depth_mm - wall_thickness_mm + 1, d=screw_head_diameter_mm);
                translate([0, 0, outer_depth_mm - wall_thickness_mm + 1])
                    cylinder(h=(screw_head_diameter_mm - screw_hole_diameter_mm)/2, d1=screw_head_diameter_mm, d2=screw_hole_diameter_mm);
            }
        }
    }
}

lenovo_wall_mount();

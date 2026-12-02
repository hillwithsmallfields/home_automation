board_width = 94;
board_height = 88;

border = 10;

board_mounting_hole_size = 3;
board_mounting_hole_offset = 3;

assembly_mounting_hole_offset = border/2;

overall_width = board_width+border*2;
overall_height = board_height+border*2;

sprue = 5;

module plate() {
     difference() {
          square([overall_width, overall_height]);
          translate([assembly_mounting_hole_offset, assembly_mounting_hole_offset]) circle(d=board_mounting_hole_size);
          translate([overall_width-assembly_mounting_hole_offset, assembly_mounting_hole_offset]) circle(d=board_mounting_hole_size);
          translate([assembly_mounting_hole_offset, overall_height-assembly_mounting_hole_offset]) circle(d=board_mounting_hole_size);
          translate([overall_width-assembly_mounting_hole_offset, overall_height-assembly_mounting_hole_offset]) circle(d=board_mounting_hole_size);
     }
}

module base_plate() {
     difference() {
          plate();
          translate([border, border]) {
               translate([board_mounting_hole_offset, board_mounting_hole_offset]) circle(d=board_mounting_hole_size);
               translate([board_width-board_mounting_hole_offset, board_mounting_hole_offset]) circle(d=board_mounting_hole_size);
               translate([board_mounting_hole_offset, board_height-board_mounting_hole_offset]) circle(d=board_mounting_hole_size);
               translate([board_width-board_mounting_hole_offset, board_height-board_mounting_hole_offset]) circle(d=board_mounting_hole_size);
          }
     }
}

module carrier_plate() {
     difference() {
          plate();
          translate([border, border]) square([board_width, board_height]);
     }
}


three_d = true;

module board_holder() {
     if (three_d) {
          base_plate();
          translate([0, 0, 25]) carrier_plate();
     } else {
          base_plate();
          translate([overall_width+sprue, 0]) carrier_plate();
     }
}

board_holder();

/* Holder for controller, logic and power boards for controlling an
 * electric hearth with an ESP32 board. */

/* ESP32 board with single relay */
controller_height = 80;
controller_width = 46;

/* A small piece of stripboard to hold diodes to force the fan circuit
 * on whenever either heating element is on even if the software has
 * messed up on that. */
logic_height = 64;
logic_width = 25;

/* A board with four power triacs and a zero-crossing detector. */
power_height = 72;
power_width = 60;

separation = 10;
border = 10;

fixing_hole_size = 3;
fixing_hole_offset = border/2;

overall_height = max(controller_height, logic_height, power_height) + border*2;
overall_width = controller_width + logic_width + power_width + border*2 + separation*2;

sprue = 3;

module controller() {
     square([controller_width, controller_height]);
}

module logic() {
     square([logic_width, logic_height]);
}

module power() {
     square([power_width, power_height]);
}

module plate() {
     difference() {
          square([overall_width, overall_height]);
          translate([fixing_hole_offset, fixing_hole_offset]) circle(d=fixing_hole_size);
          translate([overall_width - fixing_hole_offset, fixing_hole_offset]) circle(d=fixing_hole_size);
          translate([fixing_hole_offset, overall_height - fixing_hole_offset]) circle(d=fixing_hole_size);
          translate([overall_width - fixing_hole_offset, overall_height - fixing_hole_offset]) circle(d=fixing_hole_size);
     }
}

module base_plate() {
     difference() {
          plate();
          translate([border, border]) {
               translate([fixing_hole_offset, fixing_hole_offset]) circle(d=fixing_hole_size);
               translate([controller_width-fixing_hole_offset, fixing_hole_offset]) circle(d=fixing_hole_size);
               translate([fixing_hole_offset, controller_height-fixing_hole_offset]) circle(d=fixing_hole_size);
               translate([controller_width-fixing_hole_offset, controller_height-fixing_hole_offset]) circle(d=fixing_hole_size);
          }
     }
}

module carrier_plate() {
     difference() {
          plate();
          translate([border, border]) {
               controller();
               translate([separation+controller_width, 0]) {
                    translate([0, ((overall_height-2*border)-logic_height)/2]) logic();
                    translate([separation+logic_width, 0]) {
                         translate([0, ((overall_height-2*border)-power_height)/2]) power();
                    }
               }
          }
     }
}

module retainer_plate() {
     union() {
          carrier_plate();
          translate([border+controller_width+separation+logic_width+separation,
                     border+((overall_height-2*border)-power_height)/2]) {
               translate([0, 7]) square([power_width, 15]);
               translate([0, 50]) square([power_width, 7]);
      }
     }
}

three_d = false;

module board_holder() {
     if (three_d) {
          base_plate();
          translate([0, 0, 25]) carrier_plate();
          translate([0, 0, 50]) carrier_plate();
          translate([0, 0, 75]) retainer_plate();
     } else {
          base_plate();
          translate([overall_width+sprue, 0]) carrier_plate();
          translate([0, overall_height+sprue]) carrier_plate();
          translate([overall_width+sprue, overall_height+sprue]) retainer_plate();
     }
}

board_holder();

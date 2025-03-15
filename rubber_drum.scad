// Din = 68
// Dout = 68 + 2 x 3 = 74

//translate([0, 0, 11])
//drum();
//drum_base();
//drum_cut();
//translate([0, 0, -1])
//tor_hill();

//translate([0, 0, -1])
//lock_ring();
lock_ring_small();
//lock_ring_cut();

//nut_m4_hole();

//rotate([180, 0, 0])
//drum2();
//drum_base2();

//general_view();
//fix_lock();
translate([37, 5])
rotate([0, 0, 5])
linear_extrude(4, center=true)
polygon([[0, 0], [8, 0], [0, 10]]);

mirror([0, 1, 0])
translate([36.5, 7])
rotate([0, 0, 10])
linear_extrude(4, center=true)
polygon([[0, 0], [9, 0], [0, 11]]);

module fix_lock() {
  difference() {
    lock_ring_small_base();
    
    #lock_ring_small_cut();
  }
  
}

module general_view() {
  drum2();
  rotate([0, 0, 8])
  translate([0, 0, -12])
  lock_ring_small();
}

module drum2() {
  difference() {
    drum_base2();
    drum_cut2();
  }
}  

module lock_ring_small() {
  difference() {
    lock_ring_small_base();
    
    lock_ring_small_cut();
  }
  translate([39+10, -5.5-0.6, 4])
  rotate([0, 0, 177])
  lock_arc();
  
  translate([39+10, 4+0.6, 4])
  rotate([0, 0, 183])
  lock_arc2();
}

module drum_base2() {
  cylinder(d=74, h=5+5, $fn=128, center=true);
  translate([0, 0, -2.5-5/2])
  tor();
}

module drum_cut2() {
  cylinder(d=64, h=6+5, $fn=128, center=true);
  translate([0, 0, -1-4.5])
  cylinder(d=68, h=5+5, $fn=128, center=true);

  translate([0, 0, -2-2])
  cube([80, 2, 7], center=true);
  mirror([1, 1, 0])
  translate([0, 0, -2-2])
  cube([80, 2, 7], center=true);

  translate([0, 0, -1+2.5])
  tor_groove();
}

module lock_ring_small_base() {
  difference() {
    cylinder(d=78, h=4, $fn=128, center=true);
    cylinder(d=75, h=4+1, $fn=128, center=true);
  }
  tor_hill_small();  
}


module lock_ring_small_cut() {
  difference() {
    cylinder(d=84, h=4+2, $fn=128, center=true);
    cylinder(d=78, h=4+3, $fn=128, center=true);
  }
  translate([37, 0, 0])
  cube([6, 5, 5], center=true);
}

module tor_hill_small() {
  rotate_extrude($fn = 128)
  translate([37.9, 0, 0])
  scale([1.4, 0.7])
  circle(d=4, $fn=64);
}


module lock_arc() {
  difference() {
    hull() {
      rotate([90, 0, 0])
      cylinder(d=12, h=6, $fn=64, center=true);
      translate([9, 0, -4])
      cube([4, 6, 4], center=true);
    }
    translate([0, 8, 0])
    lock_arc_cut();
  }
}

module lock_arc2() {
  difference() {
    hull() {
      rotate([90, 0, 0])
      cylinder(d=12, h=3, $fn=64, center=true);
      translate([9, 0, -4])
      cube([4, 3, 4], center=true);
    }
    translate([0, 12, 0])
    lock_arc_cut();
  }
}

module lock_arc_cut() {
  rotate([0, 0, 90])
  screw_hole_proof();
}

module nut_m4_hole() {
  //cylinder(d=8, h=20, $fn=64, center=true);
  rotate([0, 90, 0])
  cylinder(d=8.2, h=18, $fn=6, center=true);
}

module screw_hole_proof() {
  hull(){
    translate([0, 0, 3.8])
    rotate([0, 90, 0])
    cylinder(d=0.5, h=31, $fn=64, center=true);
    
    rotate([0, 90, 0])
    cylinder(d=4.5, h=31, $fn=64, center=true);
  }
  nut_m4_hole();
}

module lock_ring() {
  difference() {
    lock_ring_base();
    
    lock_ring_cut();
  }
  translate([39+10, -4.5, 4])
  rotate([0, 0, 180])
  lock_arc();
  
  translate([39+10, 3, 4])
  rotate([0, 0, 180])
  lock_arc2();

//rotate_extrude($fn = 128)
//translate([40, 0, 0])
//square([5, 3], center=true);
}

module lock_ring_base() {
  difference() {
    cylinder(d=79, h=4, $fn=128, center=true);
    cylinder(d=76, h=4+1, $fn=128, center=true);
  }
  tor_hill();  
}

module lock_ring_cut() {
  difference() {
    cylinder(d=84, h=4+2, $fn=128, center=true);
    cylinder(d=79, h=4+3, $fn=128, center=true);
  }
  translate([38, 0, 0])
  cube([6, 3, 5], center=true);
}

module drum() {
  difference() {
    drum_base();
    drum_cut();
  }
}  

module drum_base() {
  cylinder(d=74, h=5, $fn=128, center=true);
  translate([0, 0, -2.5])
  tor();
}

module drum_cut() {
  cylinder(d=64, h=6, $fn=128, center=true);
  translate([0, 0, -1])
  cylinder(d=68, h=5, $fn=128, center=true);

  translate([0, 0, -2])
  cube([80, 2, 7], center=true);
  mirror([1, 1, 0])
  translate([0, 0, -2])
  cube([80, 2, 7], center=true);

  translate([0, 0, -1])
  tor_groove();
}

module tor() {
  rotate_extrude($fn = 128)
  translate([37-3/2, 0, 0])
  circle(d=3, $fn=64);
}

module tor_groove() {
  rotate_extrude($fn = 128)
  translate([37.5, 0, 0])
  circle(d=4, $fn=64);
}

module tor_hill() {
  rotate_extrude($fn = 128)
  translate([38.9, 0, 0])
  scale([1.4, 0.7])
  circle(d=4, $fn=64);
}

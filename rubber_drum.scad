// Din = 68
// Dout = 68 + 2 x 3 = 74

drum();
//drum_base()
//drum_cut();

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

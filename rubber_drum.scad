// Din = 68
// Dout = 68 + 2 x 3 = 74

drum();

module drum() {
  difference() {
    cylinder(d=74, h=5, $fn=128, center=true);
    drum_cut();
  }
}  

module drum_cut() {
  cylinder(d=64, h=6, $fn=128, center=true);
  translate([0, 0, -1])
  cylinder(d=68, h=5, $fn=128, center=true);

  translate([0, 0, -1])
  cube([80, 2, 5], center=true);
  mirror([1, 1, 0])
  translate([0, 0, -1])
  cube([80, 2, 5], center=true);
}

// Tarea 3: Body Ibañez — hueco switch 20x10mm (pared -X) + salida cable 5x5mm (base -Y)
$fn=48;
difference(){
  import("/home/saira/HarmonicBeacon/objeto /diseño de martin/Body.stl");
  // SWITCH 20(Y) x 10(Z), atraviesa pared -X. holgura 0.3 incluida (20.0x10.0 nominal)
  translate([310.99,-673.37,59.42]) cube([14,20,10]);
  // CABLE 5x5mm en la base -Y (tunel axial)
  translate([334.49,-731.37,60.92]) cube([5,17,5]);
}

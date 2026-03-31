// Dialysis Seismic Subframe (Chairless Variant)
// Parametric OpenSCAD model
// Default parameters based on typical dialysis machine specs

// === Parameters ===
plate_length = 420;      // mm
plate_width  = 320;      // mm
plate_thk    = 6;        // mm

mount_offset_x = 90;     // mm (from plate edge)
mount_offset_y = 80;     // mm (from plate edge)
mount_dia   = 70;        // mm
mount_height= 80;        // mm

outrigger_len = 160;     // mm (extension)
outrigger_w   = 30;      // mm
outrigger_thk = 4;       // mm

bumper_dia = 45;         // mm
bumper_h   = 20;         // mm

// === Modules ===
module plate(){
    cube([plate_length, plate_width, plate_thk], center=true);
}

module mount(){
    cylinder(d=mount_dia, h=mount_height, $fn=64);
}

module outrigger(len){
    cube([len, outrigger_w, outrigger_thk], center=true);
}

module bumper(){
    cylinder(d=bumper_dia, h=bumper_h, $fn=48);
}

// === Assembly ===
union(){
    // Base plate
    translate([0,0,plate_thk/2]) plate();

    // Isolation mounts (4 corners)
    for (x_sign=[-1,1], y_sign=[-1,1])
        translate([x_sign*(plate_length/2 - mount_offset_x),
                   y_sign*(plate_width/2 - mount_offset_y),
                   plate_thk + mount_height/2])
            mount();

    // Left & Right outriggers
    translate([-plate_length/2 - outrigger_len/2, 0, outrigger_thk/2])
        outrigger(outrigger_len);
    translate([ plate_length/2 + outrigger_len/2, 0, outrigger_thk/2])
        outrigger(outrigger_len);

    // Front & Rear bumpers
    translate([0, plate_width/2 + 30, bumper_h/2]) bumper();
    translate([0,-plate_width/2 - 30, bumper_h/2]) bumper();
} 
// Toyota Mark II GX110 - AC vent fin link bar (ties the 6 fins together so the
// knob moves them all). Units: mm. Print flat, no supports.
// Caliper-measured: pin_d, thick, strip_w, pitch (from the retainer bar)
// Photo-estimated:  eye_r, eye_inset, end_len

n_eyes    = 6;
pitch     = 10.85;   // centre-to-centre between neighbouring fin pins
pin_d     = 1.55;    // link pin diameter on the fins
hole_clr  = 0.35;    // added to pin_d; raise if the pins feel tight
thick     = 1.1;     // strip thickness (measured 1.14; 1.1 prints as 11 layers at 0.1)
strip_w   = 3.8;     // strip width, not counting the eyelet bulge (measured)
eye_r     = 1.75;    // outer radius of each eyelet
eye_inset = 0.4;     // hole centre, inside the eyelet-side edge of the strip
end_len   = 3.0;     // strip length past the first and last hole
arc_r     = 0;       // 0 = straight bar; 255 = same curve as the retainer bar
fillet    = 0.6;

$fn = 64;
hole_d = pin_d + hole_clr;
step   = arc_r > 0 ? 2 * asin(pitch / (2 * arc_r)) : 0;
function k(i) = i - (n_eyes - 1) / 2;

// Places children at hole i. Local +y is the eyelet side (the inner side of the curve).
module at_eye(i) {
    if (arc_r > 0) translate([0, arc_r]) rotate(k(i) * step) translate([0, -arc_r]) children();
    else translate([k(i) * pitch, 0]) children();
}

module strip2d() {
    // the strip runs below the hole line: from y = eye_inset - strip_w to y = eye_inset
    hull() {
        at_eye(0)          translate([-end_len, eye_inset - strip_w]) square([0.01, strip_w]);
        at_eye(n_eyes - 1) translate([ end_len, eye_inset - strip_w]) square([0.01, strip_w]);
    }
}

module body2d() {
    if (arc_r > 0)
        for (i = [0:n_eyes - 2]) hull() {
            at_eye(i)     translate([i == 0 ? -end_len : 0, eye_inset - strip_w]) square([0.01, strip_w]);
            at_eye(i + 1) translate([i == n_eyes - 2 ? end_len : 0, eye_inset - strip_w]) square([0.01, strip_w]);
        }
    else strip2d();
    for (i = [0:n_eyes - 1]) at_eye(i) circle(r = eye_r);
}

linear_extrude(thick) difference() {
    offset(r = -fillet) offset(r = fillet) body2d();
    for (i = [0:n_eyes - 1]) at_eye(i) circle(d = hole_d);
}

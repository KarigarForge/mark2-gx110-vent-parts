// Toyota Mark II GX110 - AC vent fin retainer bar (holds the 6 fin pivot pins,
// clips into the two windowed tabs on the vent housing)
// Units: mm. Print flat, collars facing up, no supports. PETG is fine.
// Caliper-measured: plate_t, total_t, pin_d, pitch, width, original collar 4.72
// Caliper-measured: bump_h
// Photo-estimated:  arc_r, edge_out, head, tail_out, tail_in, bump position and size

part      = "both";  // "A", "B" (mirror of A) or "both"

n_holes   = 6;
pitch     = 10.85;   // centre-to-centre between neighbouring holes
pin_d     = 2.45;    // fin pin diameter
hole_clr  = 0.35;    // added to pin_d; raise if the pins feel tight
plate_t   = 2.0;     // plate thickness
total_t   = 3.0;     // thickness at the collars
collar_d  = 3.6;     // must stay under 3.73 to clear the enclosure (was 4.72, the original size)
width     = 9.1;     // bar width
edge_out  = 2.9;     // hole centre to the outer (convex) edge
arc_r     = 255;     // radius of the arc the holes sit on (sagitta ~1.45 over 54.25)
head      = 3.2;     // bar length past the first hole (square end)
tail_out  = 3.0;     // past the last hole, outer edge
tail_in   = 6.0;     // past the last hole, inner edge (slanted end)
corner_r  = 0.5;

// Flats on the two end collars where the housing posts sit against them.
// Distance from the hole centre to the flat; set to collar_d/2 or more for no flat.
flat_head = 1.8;     // first hole, on the side facing the post
flat_tail = 1.5;     // last hole, on the side facing the post

// Clip bumps on the collar face (they snap into the housing tab windows)
bump_h      = 0.5;           // height above the plate
bump_across = 2.2;           // size across the bar (window is about 3.2)
bump_along  = 1.5;           // size along the bar (window is 2.59)
bump_in     = 2.4;           // bump centre, inward from the hole line
bump_pos    = [0.48, 4.61];  // position along the bar in hole units (0 = first hole);
                             // centres 44.34 apart to match the housing windows (2.59 wide)

$fn = 64;
hole_d  = pin_d + hole_clr;
step    = 2 * asin(pitch / (2 * arc_r));          // degrees per hole
function ang(i)  = (i - (n_holes - 1) / 2) * step;
function deg(len) = len / arc_r * 180 / PI;
function arc(r, a0, a1, k = 48) =
    [for (j = [0:k]) let (a = a0 + (a1 - a0) * j / k) [r * cos(a), r * sin(a)]];

module outline() {
    a0  = ang(0) - deg(head);
    a1o = ang(n_holes - 1) + deg(tail_out);
    a1i = ang(n_holes - 1) + deg(tail_in);
    ro  = arc_r + edge_out;
    ri  = arc_r + edge_out - width;
    offset(r = corner_r) offset(delta = -corner_r)
        polygon(concat(arc(ro, a0, a1o), arc(ri, a1i, a0)));
}

module at_holes() {
    for (i = [0:n_holes - 1]) rotate(ang(i)) translate([arc_r, 0]) children();
}

// Cuts the collar of hole i back to a flat, d from the hole centre, on the side
// facing the post (dir = 1 towards higher hole numbers, -1 towards lower).
// The flat is parallel to the posts, like the bumps.
module collar_flat(i, dir, d) {
    len = collar_d / 2 - d + 0.2;
    if (len > 0.2)
        rotate(ang(i)) translate([arc_r, 0, plate_t])
            rotate(ang(bump_pos[0]) - ang(i))
                translate([-collar_d / 2 - 0.2, dir > 0 ? d : -d - len, 0])
                    cube([collar_d + 0.4, len, total_t]);
}

module bar() {
    translate([-arc_r, 0, 0]) difference() {
        union() {
            linear_extrude(plate_t) outline();
            at_holes() cylinder(d = collar_d, h = total_t);
            // The housing tabs are parallel to each other (not radial to the arc) and
            // square to the bar at the first bump, so every bump takes that bump's angle.
            for (b = bump_pos) rotate(ang(b)) translate([arc_r - bump_in, 0, 0])
                rotate(ang(bump_pos[0]) - ang(b))
                    translate([-bump_across / 2, -bump_along / 2, 0])
                        cube([bump_across, bump_along, plate_t + bump_h]);
        }
        at_holes() translate([0, 0, -1]) cylinder(d = hole_d, h = total_t + 2);
        collar_flat(0, 1, flat_head);
        collar_flat(n_holes - 1, -1, flat_tail);
    }
}

if (part == "A") bar();
else if (part == "B") mirror([0, 1, 0]) bar();
else {
    bar();
    translate([width + 4, 0, 0]) mirror([0, 1, 0]) bar();
}

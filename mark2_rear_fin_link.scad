// Toyota Mark II GX110 - rear AC vent fin link bar (the left/right fins behind
// the front set). Clips sideways onto the mushroom-head pins, under the heads.
// Units: mm. Print flat, no supports, 0.1 mm layers.
// Caliper-measured: pin_d, head_d and pitch (from 10.18 inner / 14.49 outer across
//                   two neighbouring heads), under_head, number of pins
// Photo-estimated:  strip_w
// Chosen:           thick, slot_w, end_len (no measurement yet)

n_pins     = 5;
pitch      = 12.34;  // centre-to-centre between neighbouring pins
pin_d      = 1.77;   // pin body diameter
head_d     = 2.16;   // pin head diameter (for reference; the hole must stay smaller)
under_head = 1.58;   // exposed pin body between the fin and the head
hole_d     = 2.05;   // prints about 0.1 smaller: free on the body, caught by the head
slot_w     = 1.3;    // entry slot, narrower than the pin body so it clicks on (1.6 let go)
thick      = 1.3;    // must stay below under_head
strip_w    = 3.8;    // strip width
end_len    = 3.5;    // strip length past the first and last pin
lead_in    = 0.5;    // widening of each slot mouth at the edge

$fn = 64;
assert(thick < under_head, "bar is too thick to fit under the pin heads");
assert(hole_d < head_d, "hole is not smaller than the pin head");

function px(i) = (i - (n_pins - 1) / 2) * pitch;

module outline() {
    hull() for (s = [-1, 1])
        translate([s * (px(n_pins - 1) + end_len - strip_w / 2), 0]) circle(d = strip_w);
}

module pin_cut() {
    circle(d = hole_d);
    // slot from the hole out through the +y edge, with a flared mouth
    polygon([[-slot_w / 2, 0], [slot_w / 2, 0],
             [slot_w / 2, strip_w / 2 - lead_in], [slot_w / 2 + lead_in, strip_w / 2 + 0.1],
             [-slot_w / 2 - lead_in, strip_w / 2 + 0.1], [-slot_w / 2, strip_w / 2 - lead_in]]);
}

linear_extrude(thick) difference() {
    outline();
    for (i = [0:n_pins - 1]) translate([px(i), 0]) pin_cut();
}

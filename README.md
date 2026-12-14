# Toyota Mark II GX110 AC vent parts

3D-printable replacements for the small plastic parts inside a Toyota Mark II GX110 dashboard AC vent. On a 20-year-old car these go brittle and snap as soon as the vent is opened.

There are three parts, all parametric OpenSCAD models:

- **Fin retainer bars.** Two mirrored bars that hold the pivot pins of the six front fins and clip into the vent housing.
- **Front fin link.** The strip that ties the six front fins together so the knob moves them all.
- **Rear fin link.** The strip that ties the five rear fins together. It clips sideways onto their mushroom-head pins.

Measured from one vent and test-fitted on one car. Check the fit on yours before relying on it.

## The original parts

The measurements came from the broken originals, photographed against a steel rule and checked with calipers.

| Retainer bar | Front fin link | Rear fin link |
| --- | --- | --- |
| ![Broken retainer bar next to a steel rule](photos/retainer-bar-broken-1.jpg) | ![Fragment of the front fin link next to a steel rule](photos/front-fin-link-fragment.jpg) | ![Fragments of the rear fin link next to a steel rule](photos/rear-fin-link-fragments.jpg) |
| Cracked through at three of its six holes, with an earlier superglue repair. | One eyelet survived; the strip broke through the next one. | Broke at every pin hole. |

More angles of the retainer bar are in [`photos/`](photos/).

## Files

| File | What it is |
| --- | --- |
| `mark2_vent_fin_retainer.scad` | Source for the retainer bars. Set `part` to `"A"`, `"B"` or `"both"`. |
| `mark2_front_fin_link.scad` | Source for the front fin link. |
| `mark2_rear_fin_link.scad` | Source for the rear fin link. |
| `stl/mark2-vent-fin-retainer-pair.stl` | Both retainer bars, ready to print |
| `stl/mark2-front-fin-link.stl` | Front fin link |
| `stl/mark2-rear-fin-link.stl` | Rear fin link |
| `photos/` | The broken originals, with a rule for scale |

## Dimensions

| Part | Pins | Spacing | Hole | Thickness |
| --- | --- | --- | --- | --- |
| Retainer bar | 6 × 2.45 mm | 10.85 mm | 2.8 mm | 2 mm plate, 3 mm at the collars |
| Front fin link | 6 × 1.55 mm | 10.85 mm | 1.9 mm | 1.1 mm |
| Rear fin link | 5 × 1.77 mm (2.16 mm heads) | 12.34 mm | 2.05 mm, 1.3 mm slot | 1.3 mm |

The retainer collars are 3.6 mm across. They drop into slots in the vent enclosure, so they have to stay under 3.73 mm.

## Printing

- Print every part flat, with no supports. The retainer bars go collars up.
- 0.1 mm layer height. A 0.2 mm first layer is fine.
- Use a brim. The parts are thin and lift easily.
- If one retainer bar lifts, split the pair in the slicer and print them one at a time.

Printed and fitted in PETG. ASA should cope better with dashboard heat over time; that is not tested yet.

## If the fit is off

Each source file lists its values at the top, marked as measured or estimated. The ones most likely to need a tweak:

- `hole_clr` (retainer, front link): raise it if the pins are tight.
- `collar_d` (retainer): lower it if the collars bind in the enclosure slots.
- `bump_pos`, `bump_in` (retainer): move the clip bumps if they miss the windows in the housing tabs.
- `slot_w` (rear link): widen it if the link will not click on, narrow it if it falls off.

## Licence

[CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/). Print it, change it and share it, with credit to Karigar Forge. Don't sell it or prints of it.

## See it

- YouTube: [Karigar Forge](https://www.youtube.com/@KarigarForge)

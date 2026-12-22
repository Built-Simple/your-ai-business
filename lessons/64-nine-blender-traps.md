# 64. Nine Blender traps that made a render look wrong, and the check for each

**The lesson:** In Blender (the free 3D program we script for renders), most bad renders came from a few repeat traps. Look at a still frame before you queue a long render, and make any check that can compare nothing fail instead of passing.

**Why:** Each trap below cost us at least one wasted render. We saw them between 2026-11-21 and 2026-12-19. Blender's version wasn't recorded on most; only the first one is known to be Blender 5. Re-check each on your version.

**How to apply:**
- **Layered animation data (Blender 5, seen 2026-12).** A script that read `action.fcurves` crashed, and the check then printed PASS having compared nothing. Reach the curves (the animation values over time) through the action's layers. Make a check fail when it compared fewer things than expected.
- **Spin by full turns.** Going from a tumbled pose to a keyed pose by straight interpolation turned the part many times and flashed the frame white. Turn the short way, and test each frame's turn.
- **Keys read through `frame_set` changed on every run.** Compute keys from the curves and print a hash; compare three runs.
- **Light keyed only while on.** With linear interpolation the last "half-on" value faded across the whole gap. Key an explicit zero.
- **Look presets.** Handlers set before the scene reset vanish, and an outline effect enabled during the render step isn't drawn.
- **Shapes revolved around an axis** can collapse to points, produce NaN (not-a-number) positions, and render fully black. Keep profiles off zero radius.
- **A shutter key of exactly zero** blows the frame out white. Keep the shutter above zero.
- **Dark materials** read mid-grey under a strong key light, and long objects in tall phone-shaped frames look small. Lay them along the frame's diagonal, and look at stills.
- **glTF export** poses everything at frame zero unless you set the current-frame option.

**Example:** A black still means check for NaN in the part vertices before you touch the lights.

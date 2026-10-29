# Zen Essentials styling

Larger Essential icons over two blurred favicon layers: a darkened bottom layer and an oppositely rotated, radially masked Color Burn layer. The sharp icon zooms and tilts on hover while the bottom darkens. Tiles use a hand cursor. Regular pinned tabs and folders are outside this customization.

## Install or update

1. In Zen, open `about:support` and choose **Open Profile Folder**.
2. Create a `chrome` folder inside that profile if it does not exist.
3. Copy this `userChrome.css` into `chrome/userChrome.css`. Back up an existing file first; if it contains other customizations, append these styles instead of replacing it.
4. In `about:config`, set `toolkit.legacyUserProfileCustomizations.stylesheets` to `true`.
5. Fully quit and reopen Zen. Repeat the copy and restart after editing the repository file.

To remove, delete these styles from the profile copy and restart Zen.

## Adjust

Edit the variables at the top of `userChrome.css`:

| Variable suffix (`--wh-essential-…`) | Default | Meaning |
| --- | --- | --- |
| `icon-size` | `20px` | Resting icon size |
| `padding` | `4px` | Space around the icon |
| `tile-ratio` | `1 / 1` | Tile width / height; try `3 / 2`, or `auto` for original sizing |
| `border-only` | `1` | Toggle: `0` keeps the filled background; `1` cuts out the center, leaving a colored tile border |
| `border-width` | `2px` | Border thickness when border-only is `1` |
| `border-hover-fill` | `1` | In border mode, `1` fades the center back in on hover; `0` keeps the border only |
| `hover-zoom` | `1.12` | Hover scale; `1` disables zoom |
| `hover-rotation` | `10deg` | Maximum tilt magnitude; `0deg` disables rotation |
| `background-blur` | `24px` | Background Gaussian blur radius, including at rest; `0px` disables blur |
| `background-rotation` | `180deg` | Blurred background rotation; `180deg` flips both axes, `0deg` restores the original orientation |
| `idle-darkness` | `0.15` | Resting black overlay above the bottom image, beneath the middle and sharp layers; `0` disables it |
| `hover-darkness` | `0.6` | Hover overlay amount, from `0` (none) to `1` (opaque) |
| `middle-opacity` | `1` | Resting middle-layer opacity; `0` disables it |
| `middle-hover-opacity` | `1` | Middle-layer opacity on hover; set both opacity values to `0` to disable it entirely |
| `middle-blur` | `24px` | Middle favicon blur, independent of bottom blur; `0px` disables it |
| `middle-rotation-offset` | `180deg` | Rotation added to the bottom angle; defaults give bottom `180deg`, middle `360deg`, facing opposite directions |
| `middle-blend-mode` | `color-burn` | Middle-layer blending; try `hard-light` for strong contrast, `difference` for contrasting colors, or `multiply` for a gentler effect |
| `middle-mask-radius` | `70px` | Radius of the middle layer's circular mask |
| `middle-mask-core` | `35%` | Mask's fully visible inner stop; increase for a larger solid center |
| `middle-mask-edge` | `100%` | Mask's transparent outer stop; keep greater than the core |
| `middle-mask` | Radial gradient | Uses the three mask controls above; set to `none` to disable the mask |
| `shadow-strength` | `0` | Old shadow is off by default; `1` restores it, intermediate values soften it |
| `shadow-radius` | `36px` | Outer shadow blur radius; an inner shadow uses one third of this value |
| `shadow-color` | `rgb(0 0 0 / 0.75)` | Resting shadow color and opacity |
| `hover-shadow-color` | `transparent` | Hover shadow color; transparent fades it out as the overlay darkens |
| `transition` | `180ms` | Effect duration |

Tiles fill their existing grid columns and grow vertically to match the ratio. Icon size plus padding is the minimum height, so very wide ratios in narrow columns can be constrained. Favicons stay square and centered.

Border mode masks the combined blurred layers after blending. At rest, the center reveals the sidebar behind the sharp favicon; hovering fades that center back in without changing the border's color, brightness, or width. Set `border-hover-fill` to `0` for a permanent border. The reveal uses `transition` and is instant with reduced motion. Hover darkening and middle-layer hover opacity apply only in filled mode (`border-only: 0`). The optional foreground shadow remains independently controlled by `shadow-strength` (off by default).

Tilt varies deterministically by icon position, not randomly per hover. Reduced motion disables zoom, rotation, and transitions; background darkening and the shadow change still apply instantly. Larger values may clip or overlap in a narrow sidebar; low-resolution favicons may look soft when enlarged.

Both blurred layers use Zen's `--zen-essential-tab-icon` and remain contained within each tile. The sharp foreground icon does not receive blending or blur. No change to `zen.theme.essentials-favicon-bg` is needed. Missing or transparent favicons may leave some plain background visible. This replaces Zen's selected-tab background treatment.

Color Burn can become very dark with some favicons. Reduce both middle opacity values, or set `middle-mask: none` temporarily to compare blend modes without the radial fade.

Selectors were checked against Zen's upstream styles; appearance still needs a check in your installed version. If nothing changes, check the active profile, filename (not `.css.txt`), preference, and conflicting Zen Mods or custom CSS.

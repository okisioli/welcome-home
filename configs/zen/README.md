# Zen Essentials styling

Larger Essential icons on adjustable tiles with blurred favicon backgrounds. Hover zooms and tilts the sharp foreground icon while darkening only the background. Regular pinned tabs and folders are outside this customization.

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
| `icon-size` | `30px` | Resting icon size, about twice a standard 16px favicon |
| `padding` | `4px` | Space around the icon |
| `tile-ratio` | `1 / 1` | Tile width / height; try `3 / 2`, or `auto` for original sizing |
| `hover-zoom` | `1.12` | Hover scale; `1` disables zoom |
| `hover-rotation` | `10deg` | Maximum tilt magnitude; `0deg` disables rotation |
| `background-blur` | `24px` | Background Gaussian blur radius, including at rest; `0px` disables blur |
| `hover-darkness` | `0.6` | Black background overlay on hover, from `0` (none) to `1` (opaque) |
| `transition` | `180ms` | Effect duration |

Tiles fill their existing grid columns and grow vertically to match the ratio. Icon size plus padding is the minimum height, so very wide ratios in narrow columns can be constrained. Favicons stay square and centered.

Tilt varies deterministically by icon position, not randomly per hover. Reduced motion disables zoom, rotation, and transitions; background darkening still applies instantly. Larger values may clip or overlap in a narrow sidebar; low-resolution favicons may look soft when enlarged.

The background uses Zen's `--zen-essential-tab-icon` on all Essentials and overrides its selected-tab background treatment. No change to `zen.theme.essentials-favicon-bg` is needed. Missing or transparent favicons may leave some plain background visible; foreground icons are never intentionally blurred.

Selectors were checked against Zen's upstream styles; appearance still needs a check in your installed version. If nothing changes, check the active profile, filename (not `.css.txt`), preference, and conflicting Zen Mods or custom CSS.

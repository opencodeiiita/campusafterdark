## Rooftop Detective — 0x-code-ss


## Where the Keeper comes from

- **Player scene:** `res://scenes/player.tscn` (`scenes/player.tscn`)
- **Sprite texture:** `res://art/keeper.png` (`art/keeper.png`), assigned to the root `Sprite2D`'s **Texture**

## Position of `Player` in `scenes/roof.tscn

- Original : X:320 ; Y:200
- Updated : X:400 ; Y:200

## Screenshots

**Before** (X = 320):

![Keeper at the original position](0x-code-ss-before.png)

**After** (X = 400):

![Keeper moved 80 px to the right](0x-code-ss-after.png)

## What changed

Increasing X by 80 moved the Keeper 80 pixels to the right in Arcade Alley, because X measures horizontal distance from the scene's left edge while Y (its height on screen) stayed the same.

restored original position (320,200) in `scenes/roof.tscn`;

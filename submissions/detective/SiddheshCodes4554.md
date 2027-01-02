# Where the Keeper spawns

The Player instance in `scenes/roof.tscn` sets the starting position. Its scene is `scenes/player.tscn`, where the root Sprite2D uses `res://art/keeper.png` as its texture.

| Original (320, 200) | Test (400, 200) |
| --- | --- |
| ![Original position](https://raw.githubusercontent.com/SiddheshCodes4554/campusafterdark/11a7823bfedd580d3eae8085723eb58afd59a434/setup.jpg) | ![Shifted position](https://raw.githubusercontent.com/SiddheshCodes4554/campusafterdark/11a7823bfedd580d3eae8085723eb58afd59a434/shifted.jpg) |

Increasing X by 80 moved the Keeper one eighth of the 640-pixel viewport to the right while its feet stayed on the same row of tiles.

I restored the Player position to `Vector2(320, 200)` after recording the second frame.

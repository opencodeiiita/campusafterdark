# Keeper movement — Pranay207

The submitted `player.gd` extends `Sprite2D`, exports `speed` with a default of `200.0`, and uses Godot's built-in arrow-key actions through `Input.get_vector`. That method limits the input vector's length to one, so diagonal movement covers the same distance as straight movement. Multiplying by `delta` makes the displacement independent of the frame rate.

## Verification

Verified with standard Godot `4.8.stable.official.6b1d9928d` on Windows 11 x64.

```sh
godot --headless --path . --script submissions/movement/Pranay207/verify_movement.gd
```

Result: **16 assertions, 0 failures**. The checks cover four directions, four arrow-key bindings, diagonal distance and symmetry, opposing keys, no input, zero delta, frame subdivision, doubled speed, and the Inspector export flag.

For the editor check, the submitted script was temporarily copied to `scripts/player.gd`. In `scenes/player.tscn`, the Player root's **Speed** field appeared in the Inspector. Its value was changed from **200** to **400**, the scene was saved, and the game was started with **F5**. The Output panel showed **0 errors and 0 warnings**. The original game script, scene, and project files were restored afterward.

- [Inspector at Speed 200](inspector-speed-200.jpg)
- [Inspector at Speed 400](inspector-speed-400.jpg)
- [Running game with the Speed 400 override](runtime-speed-400.jpg)

## Gameplay recording

[Watch or download the gameplay recording](gameplay.mp4).

The video is an **automated arrow-action demonstration**, recorded from the running engine with [Godot Movie Maker](https://docs.godotengine.org/en/stable/tutorials/animation/creating_movies.html) at **640×360, 30 FPS**. `demo_movement.gd` drives the actual movement script with held `ui_*` actions, showing all four directions, diagonals, and speeds of **200** and **400**. It ends at the original `(320, 200)` position. The file was converted from Godot's AVI output to a silent H.264 MP4 for browser playback.

Reproduce the engine capture:

```sh
godot --path . --fixed-fps 30 --script submissions/movement/Pranay207/demo_movement.gd --write-movie movement-demo.avi --audio-driver Dummy
```

All submitted files are contained in `submissions/movement/Pranay207/`.

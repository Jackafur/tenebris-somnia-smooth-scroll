<img src="icon.png" width="128" alt="Pixel art of a green door with motion lines">

# Smooth Scroll for Tenebris Somnia

A small mod that makes the sideways scrolling in Tenebris Somnia smoother.

**This is vibe coded.** I noticed the scrolling looked off and had Claude (an AI) figure out why and write the mod. We tested what we could together but I'm not that far into the game so I probably won't notice if something breaks later on. That's where you come in.

**Back up your saves before you try it.** They're in `%LOCALAPPDATA%\TenebrisSomnia\Saved\SaveGames`.

## What's wrong with the scrolling

When you run the picture moves 70 pixels a second. The game is locked to 60 frames a second. Those don't line up so every 6th frame the picture jumps 2 pixels instead of 1. That's about 10 little jerks every second and you can see it in any long hallway.

This mod lifts the 60 lock so the game can run as fast as your monitor. The jumps go away because there are enough frames for every pixel. It's still chunky pixel art. If your monitor is 60 Hz this won't do anything for you.

## Does it speed the game up?

A tiny bit. Walking and running stay the same but attacks and some traps are about 1 to 3% faster than at the normal 60. It doesn't keep getting faster the higher you go either. 360 is about the same as 120.

It looks like a rounding thing. At 60 the game waits for the next frame so each attack ends up a hair slower. With more frames it waits less.

This is the first enemy walking at me and attacking at different frame rates.

| Frame rate | Enemy walk speed | Time per attack |
| --- | --- | --- |
| 60 (normal) | 55.0 | 1.267 s |
| 120 | 55.0 | 1.250 s |
| 144 | 55.0 | 1.250 s |
| 165 | 55.0 | 1.255 s |
| 240 | 54.9 | 1.250 s |
| 360 | 54.9 | 1.250 s |

This is everything else I checked.

- **Run speed and electric wire damage:** the same at 60 and 165.
- **Floor forks:** about 3% faster from 120 up to 360. At 360 they hit just as often and do the same damage as at 60.
- **My pipe:** about 2% faster at 360. Same damage.
- **My gun:** about 3% faster at 360. Same damage.
- **One early cutscene:** the right speed at both 60 and 360.

**Not tested:** Windows, bosses, the rest of the cutscenes, reloading and most of the puzzles. I made this on Linux.

## Install

1. Download `UE4SS_v4.0.0.zip` from the [UE4SS releases page](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/v4.0.0). That's the free mod loader this needs. Don't get the one that starts with zDEV.
2. In Steam right click the game and pick **Manage > Browse local files**. Then open `TenebrisSomnia\Binaries\Win64`.
3. Unzip UE4SS in there. `dwmapi.dll` should end up right next to `TenebrisSomnia-Win64-Shipping.exe`. If Windows put everything in an extra folder move what's inside it up or the mod won't load.
4. Download `SmoothScroll.zip` from [this page's releases](../../releases) and unzip it into `ue4ss\Mods`. You should have `ue4ss\Mods\SmoothScroll` with a `Scripts` folder right inside it.
   - UE4SS comes with a few mods of its own turned on. I tested with those off. To do the same open `ue4ss\Mods\mods.txt`, delete everything in it and save. SmoothScroll still loads.
5. Start the game and turn on **VSync** in its settings. Without it you might see tearing.

**On Linux or Steam Deck** also put this in the game's launch options.

```
WINEDLLOVERRIDES="dwmapi=n,b" %command%
```

## Use

It turns itself on. **Press F8 to switch between the mod and the normal 60** while you play. If something seems weird press F8 and see if it goes away.

It goes up to 360. To set a lower limit change the number in `SmoothScroll\fps.txt` and press F8 twice.

## Remove

Delete the `SmoothScroll` folder. To take out UE4SS too delete `dwmapi.dll` and the `ue4ss` folder. The mod doesn't change any of the game's own files.

## Found something?

[Open an issue](../../issues) and tell me where you were in the game, your monitor's Hz and if F8 fixed it. Please keep spoilers out of the title.

This is a fan mod. It has nothing to do with the people who made the game.

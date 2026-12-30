# Cinq

A pastel redesign of the [Obsidian UI Library](https://github.com/deividcomsono/Obsidian) for Roblox: five petal colours, a ribbon stripe, a corner bow and clover toggles, in light and dark themes.

The API is the same as Obsidian's, so the [Obsidian documentation](https://docs.mspaint.cc/obsidian) still applies.

## Run the demo

1. Download this repository.
2. Copy `Library.lua`, `addons` and `assets` into a folder named `Cinq` in your executor's workspace.
3. Run `Demo.lua`. Press RightControl to hide or show the window.

The Lua files load with `readfile` and the images with `getcustomasset`.

## Use it in a script

```lua
local repo = "https://raw.githubusercontent.com/ShrimperIsReal/Cinq/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()

local Window = Library:CreateWindow({
    Title = "My script",
    Footer = "made with Cinq",
})

local Tab = Window:AddTab("Main", "house")
local Box = Tab:AddLeftGroupbox("Options", "sparkles")

Box:AddToggle("Example", { Text = "Clover toggle", Default = true })
```

## What Cinq adds

| Feature | How to use it |
| --- | --- |
| Accent colours | `Library:SetPetalAccent("Rose")`, or `"Apricot"`, `"Matcha"`, `"Sky"`, `"Wisteria"` |
| Themes | `Default` (Day), `Cinq Night` and the original `Obsidian`, in ThemeManager |
| Decorations | Set `ShowBow`, `ShowBlossoms` or `ShowClovers` to `false` in `CreateWindow` to hide them |
| Automatic light or dark shading | Set `Library.AutoLightTheme = false` to control `Library.IsLightTheme` yourself |

## Credits

- Based on [Obsidian](https://github.com/deividcomsono/Obsidian) by deividcomsono, under the MIT license. See [LICENSE](LICENSE).
- The clover, bow and flower images in `assets` were made for Cinq.
- If `getcustomasset` is missing, these Creator Store images are used instead: [clover](https://create.roblox.com/store/asset/82655570446101) by Aydenistic, [ribbon](https://create.roblox.com/store/asset/17659768272) by OddJas and [cherry blossom](https://create.roblox.com/store/asset/6560689468) by Bongo_Lad.

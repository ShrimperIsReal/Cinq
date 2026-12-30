--// Cinq demo: run this in-game to try the design. RightControl shows / hides the window.
--// Everything loads from the "Cinq" folder in your executor's workspace, nothing from GitHub.
local Folder = "Cinq/"

local function Load(Path)
    Path = Folder .. Path
    assert(isfile(Path), "Missing file in the executor workspace: " .. Path)

    local Chunk, Error = loadstring(readfile(Path), "=" .. Path)
    return assert(Chunk, Error)()
end

local Library = Load("Library.lua")
local ThemeManager = Load("addons/ThemeManager.lua")
local SaveManager = Load("addons/SaveManager.lua")

local Options, Toggles = Library.Options, Library.Toggles

local Window = Library:CreateWindow({
    Title = "Cinq",
    Footer = "five petals, one bouquet",
    Icon = Library.Motifs.Clover,
    IconSize = UDim2.fromOffset(24, 24),
    Size = UDim2.fromOffset(760, 560),
    ShowCustomCursor = false,

    --// Decorations, all optional
    ShowBow = true,
    ShowBlossoms = true,
    ShowClovers = true,
})

local Watermark = Library.WindowContainer:FindFirstChild("CloverWatermark")
if Watermark and isfile("Cinq/watermark.png") then
    Library:RemoveFromRegistry(Watermark) -- stops themes from tinting it
    Watermark.Image = getcustomasset("Cinq/watermark.png")
    Watermark.ImageColor3 = Color3.new(1, 1, 1) -- original colours
    Watermark.ImageTransparency = 0.5 -- 0 = solid, 1 = invisible
    Watermark.ScaleType = Enum.ScaleType.Fit
    Watermark.Rotation = 0
    Watermark.Size = UDim2.fromOffset(300, 170)
    Watermark.Position = UDim2.new(1, 0, 1, -6)
end

local Tabs = {
    Home = Window:AddTab("Bouquet", "flower-2"),
    Controls = Window:AddTab("Controls", "sliders-horizontal"),
    Extras = Window:AddTab("Extras", "sparkles"),
    Settings = Window:AddTab("Settings", "settings"),
}

--// Bouquet: accent and look
local PetalNames = {}
for _, Petal in Library.Petals do
    table.insert(PetalNames, Petal.Name)
end

local Accent = Tabs.Home:AddLeftGroupbox("Petals", "palette")
Accent:AddLabel("Pick a petal to recolor every control.", true)
for _, Name in PetalNames do
    Accent:AddButton(Name, function()
        Library:SetPetalAccent(Name)
        Library:Notify({ Title = Name, Description = "Accent changed", Time = 3 })
    end)
end

local Mood = Tabs.Home:AddRightGroupbox("Mood", "sun-moon")
Mood:AddButton("Day", function()
    ThemeManager:ApplyTheme("Default")
end)
Mood:AddButton("Night", function()
    ThemeManager:ApplyTheme("Cinq Night")
end)

--// Put any image in your executor's workspace folder and load it from here
local Picture = Tabs.Home:AddRightGroupbox("Your picture", "image")
Picture:AddLabel("Put an image in your executor's workspace folder, then type its path.", true)
Picture:AddInput("PicturePath", {
    Text = "File path",
    Default = "Cinq/picture.png",
    Finished = true,
    ClearTextOnFocus = false,
})
Picture:AddButton("Show picture", function()
    local Path = Options.PicturePath.Value
    if not (getcustomasset and isfile) then
        Library:Notify({ Title = "Not supported", Description = "This executor has no getcustomasset", Time = 5 })
        return
    end
    if not isfile(Path) then
        Library:Notify({ Title = "File not found", Description = Path, Time = 5 })
        return
    end

    local Success, Asset = pcall(getcustomasset, Path)
    if Success then
        Window:SetBackgroundImage(Asset)
    else
        Library:Notify({ Title = "Could not load picture", Description = tostring(Asset), Time = 5 })
    end
end)
Picture:AddButton("Remove picture", function()
    Window:SetBackgroundImage("")
end)

--// Controls
local Basics = Tabs.Controls:AddLeftGroupbox("Basics", "toggle-right")
Basics:AddToggle("DemoToggle", { Text = "Clover toggle", Default = true, Tooltip = "The knob blooms when it is on" })
Basics:AddToggle("DemoToggleOff", { Text = "Sleeping toggle", Default = false })
Basics:AddToggle("DemoToggleDisabled", { Text = "Disabled toggle", Default = true, Disabled = true })
Basics:AddCheckbox("DemoCheckbox", { Text = "Checkbox", Default = true })
Basics:AddDivider()
Basics:AddSlider("DemoSlider", { Text = "Slider", Default = 55, Min = 0, Max = 100, Rounding = 0, Suffix = "%" })
Basics:AddSlider("DemoCompact", { Text = "Compact", Default = 3, Min = 1, Max = 5, Rounding = 0, Compact = true })

local Pickers = Tabs.Controls:AddRightGroupbox("Pickers", "list")
Pickers:AddDropdown("DemoDropdown", { Text = "Single", Values = PetalNames, Default = 1 })
Pickers:AddDropdown("DemoMulti", { Text = "Multiple", Values = PetalNames, Default = { "Rose", "Sky" }, Multi = true })
Pickers:AddInput("DemoInput", { Text = "Text", Placeholder = "Write something" })
Pickers:AddLabel("Color"):AddColorPicker("DemoColor", { Default = Library.Petals[5].Color, Title = "Color" })
Pickers:AddLabel("Keybind"):AddKeyPicker("DemoKey", { Default = "G", Mode = "Toggle", Text = "Demo keybind" })

--// Extras
local Notes = Tabs.Extras:AddLeftGroupbox("Notifications", "bell")
Notes:AddButton("Send five notifications", function()
    for _, Name in PetalNames do
        Library:Notify({ Title = Name, Description = "Each timer uses the next petal", Time = 5 })
        task.wait(0.15)
    end
end)

local Nested = Tabs.Extras:AddRightTabbox()
local First, Second = Nested:AddTab("First"), Nested:AddTab("Second")
First:AddLabel("Tabboxes follow the same style.", true)
Second:AddToggle("DemoNested", { Text = "Toggle in a tabbox", Default = true })

--// Settings
local Menu = Tabs.Settings:AddLeftGroupbox("Menu", "wrench")
Menu:AddLabel("Menu keybind"):AddKeyPicker("MenuKeybind", { Default = "RightControl", NoUI = true, Text = "Menu keybind" })
Menu:AddButton("Unload", function()
    Library:Unload()
end)
Library.ToggleKeybind = Options.MenuKeybind

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind", "PicturePath" })
ThemeManager:SetFolder("Cinq")
SaveManager:SetFolder("Cinq/demo")
SaveManager:BuildConfigSection(Tabs.Settings)
ThemeManager:ApplyToTab(Tabs.Settings)

Library:Notify({ Title = "Cinq", Description = "Press RightControl to hide or show the window", Time = 6 })

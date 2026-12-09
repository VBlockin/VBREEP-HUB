
-- VBREEP HUB V1.0
-- Roblox Studio LocalScript
-- Letakkan di StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Hapus UI lama jika ada
local old = playerGui:FindFirstChild("VBREEPHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "VBREEPHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local blue = Color3.fromRGB(48, 120, 255)
local dark = Color3.fromRGB(17, 20, 29)
local panel = Color3.fromRGB(25, 30, 43)
local white = Color3.fromRGB(240, 243, 255)

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function makeLabel(parent, text, size, position)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = white
    l.TextSize = size
    l.Font = Enum.Font.GothamMedium
    l.Position = position
    l.Size = UDim2.new(1, -20, 0, 30)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

-- Main frame
local main = Instance.new("Frame")
main.Name = "MainFrame"
main.Size = UDim2.new(0, 520, 0, 340)
main.Position = UDim2.new(0.5, -260, 0.5, -170)
main.BackgroundColor3 = dark
main.Parent = gui
corner(main, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = blue
stroke.Thickness = 1.5
stroke.Parent = main

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 52)
header.BackgroundColor3 = panel
header.Parent = main
corner(header, 14)

local title = makeLabel(
    header, "VBREEP HUB  |  V1.0", 19,
    UDim2.new(0, 16, 0, 10)
)
title.Size = UDim2.new(0, 300, 0, 30)
title.TextColor3 = blue

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 38, 0, 35)
close.Position = UDim2.new(1, -47, 0, 8)
close.Text = "X"
close.TextColor3 = white
close.BackgroundColor3 = Color3.fromRGB(170, 55, 65)
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.Parent = header
corner(close, 8)

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.new(0, 10, 0, 62)
sidebar.Size = UDim2.new(0, 140, 1, -72)
sidebar.BackgroundColor3 = panel
sidebar.Parent = main
corner(sidebar, 10)

-- Content
local content = Instance.new("Frame")
content.Position = UDim2.new(0, 160, 0, 62)
content.Size = UDim2.new(1, -170, 1, -72)
content.BackgroundColor3 = panel
content.Parent = main
corner(content, 10)

local pages = {}
local currentPage

local function newPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.new(1, -12, 1, -12)
    page.Position = UDim2.new(0, 6, 0, 6)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.Parent = page

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 8)
    padding.PaddingLeft = UDim.new(0, 8)
    padding.PaddingRight = UDim.new(0, 8)
    padding.Parent = page

    pages[name] = page
    return page
end

local function showPage(name)
    for n, page in pairs(pages) do
        page.Visible = (n == name)
    end
    currentPage = name
end

local function addButton(parent, text, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 36)
    b.BackgroundColor3 = panel
    b.TextColor3 = white
    b.Text = text
    b.TextSize = 13
    b.Font = Enum.Font.GothamMedium
    b.Parent = parent
    corner(b, 7)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function addToggle(parent, text, default, callback)
    local enabled = default

    local b = addButton(parent, "", function()
        enabled = not enabled
        b.Text = text .. (enabled and "  [ON]" or "  [OFF]")
        b.BackgroundColor3 = enabled and blue or panel
        callback(enabled)
    end)

    b.Text = text .. (enabled and "  [ON]" or "  [OFF]")
    b.BackgroundColor3 = enabled and blue or panel
    return b
end

-- Create pages
local home = newPage("Main Menu")
local info = newPage("Player Info")
local visual = newPage("Visual")
local performance = newPage("Performance")
local settingsPage = newPage("Settings")
local about = newPage("About")

-- Sidebar tabs
local tabs = {
    "Main Menu",
    "Player Info",
    "Visual",
    "Performance",
    "Settings",
    "About"
}

for _, name in ipairs(tabs) do
    local b = addButton(sidebar, name, function()
        showPage(name)
    end)
    b.Size = UDim2.new(1, -12, 0, 38)
    b.Position = UDim2.new(0, 6, 0, 0)
end

-- Main Menu
makeLabel(home, "WELCOME TO VBREEP HUB", 17,
    UDim2.new(0, 0, 0, 0))

makeLabel(home, "Your Roblox control panel.", 13,
    UDim2.new(0, 0, 0, 40))

addButton(home, "Refresh Player Information", function()
    showPage("Player Info")
end)

addButton(home, "Open Settings", function()
    showPage("Settings")
end)

-- Player Info
makeLabel(info, "PLAYER INFORMATION", 16,
    UDim2.new(0, 0, 0, 0))

local playerInfo = makeLabel(info, "", 13,
    UDim2.new(0, 0, 0, 40))
playerInfo.Size = UDim2.new(1, -10, 0, 150)
playerInfo.TextYAlignment = Enum.TextYAlignment.Top

local function updateInfo()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    playerInfo.Text =
        "Username: " .. player.Name ..
        "\nDisplay Name: " .. player.DisplayName ..
        "\nUser ID: " .. player.UserId ..
        "\nAccount Age: " .. player.AccountAge .. " days" ..
        "\nHealth: " .. (humanoid and math.floor(humanoid.Health) or "N/A") ..
        "\nWalkSpeed: " .. (humanoid and humanoid.WalkSpeed or "N/A")
end

addButton(info, "Refresh Information", updateInfo)

-- Visual settings
makeLabel(visual, "VISUAL SETTINGS", 16,
    UDim2.new(0, 0, 0, 0))

local originalShadows = Lighting.GlobalShadows

addToggle(visual, "Global Shadows", originalShadows, function(state)
    Lighting.GlobalShadows = state
end)

-- Performance settings
makeLabel(performance, "PERFORMANCE", 16,
    UDim2.new(0, 0, 0, 0))

local effects = {}
for _, obj in ipairs(Lighting:GetChildren()) do
    if obj:IsA("PostEffect") then
        table.insert(effects, {
            object = obj,
            original = obj.Enabled
        })
    end
end

addToggle(performance, "Reduce Post Effects", false, function(state)
    for _, item in ipairs(effects) do
        if item.object.Parent then
            item.object.Enabled = state and false or item.original
        end
    end
end)

-- Settings
makeLabel(settingsPage, "HUB SETTINGS", 16,
    UDim2.new(0, 0, 0, 0))

addButton(settingsPage, "Close Hub", function()
    main.Visible = false
end)

addButton(settingsPage, "Show Hub", function()
    main.Visible = true
end)

-- About
makeLabel(about, "VBREEP HUB", 20,
    UDim2.new(0, 0, 0, 0))

makeLabel(about, "Version: 1.0\nCreated for Roblox Studio\nUI project by VBREEP",
    13, UDim2.new(0, 0, 0, 40))

-- Close and reopen
local openButton = Instance.new("TextButton")
openButton.Size = UDim2.new(0, 115, 0, 38)
openButton.Position = UDim2.new(0, 15, 0.5, -19)
openButton.Text = "VBREEP HUB"
openButton.TextColor3 = white
openButton.BackgroundColor3 = blue
openButton.Font = Enum.Font.GothamBold
openButton.TextSize = 13
openButton.Parent = gui
corner(openButton, 9)
openButton.Visible = false

close.MouseButton1Click:Connect(function()
    main.Visible = false
    openButton.Visible = true
end)

openButton.MouseButton1Click:Connect(function()
    main.Visible = true
    openButton.Visible = false
end)

-- Initial page
showPage("Main Menu")
updateInfo()

print("VBREEP HUB V1.0 loaded successfully!")

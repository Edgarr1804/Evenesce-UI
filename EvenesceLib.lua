local Evenesce = loadstring(game:HttpGet("https://raw.githubusercontent.com/USERNAME/REPO/main/EvenesceLib.lua"))()

local Window = Evenesce:CreateWindow({
	Title = "Evenesce",
	Subtitle = "User • Universal",
	ToggleKey = Enum.KeyCode.RightShift,
	UnloadKey = Enum.KeyCode.End,
	Watermark = true,
	KeybindList = true,
})

-- 1. Pasang Home Dashboard
Window:AddHomeTab({
	Role = "OWNER",
	Region = "SG",
	Access = "Lifetime",
	Build = "v1.0.0",
	DiscordTitle = "Join the Evenesce Discord",
	DiscordInvite = "discord.gg/evenesce",
	Changelog = {
		"Converted Evenesce into a standalone personal UI library",
		"Added smooth CanvasGroup page cross-fades & keybind list",
	},
})

-- 2. Buat Tab & Fitur Game Kamu
local FarmTab = Window:AddTab("Auto Farm", "⚔", { "Main", "Settings" })
local LeftSec = FarmTab:AddSection("Combat & Farm", "Left")
local RightSec = FarmTab:AddSection("Player Modifiers", "Right")

local autoAttackToggle = LeftSec:AddCheckbox("Auto Attack", false, false, true, function(state)
	print("Auto Attack:", state)
end)

-- Hubungkan Checkbox ke Keybind List (tekan Q untuk toggle)
local kbAttack = Window:AddKeybind("Auto Attack", Enum.KeyCode.Q, "Toggle", function(state)
	autoAttackToggle.Set(state, true)
end)

LeftSec:AddSlider("Attack Range", 5, 100, 25, " studs", function(val)
	print("Range:", val)
end)

LeftSec:AddDropdown("Target Priority", { "Nearest", "Lowest HP", "Boss Only" }, 1, function(opt)
	print("Priority:", opt)
end)

RightSec:AddSlider("WalkSpeed", 16, 200, 16, "", function(val)
	local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = val
	end
end)

RightSec:AddButton("Send Test Toast", function()
	Window:Notify("Evenesce", "Script berjalan lancar!", 3.0)
end)

-- 3. Tab Configs bawaan
local CfgTab = Window:AddTab("Configs", "⚙", { "Interface" })
local UiSec = CfgTab:AddSection("UI Controls", "Left")

UiSec:AddCheckbox("Enable Keybinds", true, false, false, function(on)
	Window:SetKeybindsEnabled(on)
end)

UiSec:AddCheckbox("Show Keybind List", true, false, false, function(on)
	Window:SetKeybindListVisible(on)
end)

UiSec:AddCheckbox("Show Watermark", true, false, false, function(on)
	Window:SetWatermarkVisible(on)
end)

UiSec:AddButton("Unload UI [END]", function()
	Window:Destroy()
end)

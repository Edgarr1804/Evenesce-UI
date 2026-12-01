local Evenesce = loadstring(game:HttpGet("https://raw.githubusercontent.com/Edgarr1804/Evenesce-UI/main/EvenesceLib.lua"))()

local Window = Evenesce:CreateWindow({
	Title = "Evenesce",
	Subtitle = "User • Universal",
	ToggleKey = Enum.KeyCode.RightShift,
	UnloadKey = Enum.KeyCode.End,
	Watermark = true,
	KeybindList = true,
})

Window:AddHomeTab({
	Role = "OWNER",
	Region = "SG",
	Access = "Lifetime",
	Build = "v1.0.0",
	DiscordTitle = "Join the Evenesce Discord",
	DiscordInvite = "discord.gg/evenesce",
	Changelog = {
		"Evenesce UI Library hosted on GitHub",
		"Smooth transitions & keybind list ready",
	},
})

local MainTab = Window:AddTab("Main", "⚔", { "General", "Settings" })
local LeftSec = MainTab:AddSection("Automation", "Left")
local RightSec = MainTab:AddSection("Character", "Right")

local autoToggle = LeftSec:AddCheckbox("Auto Farm", false, false, true, function(state)
	print("Auto Farm:", state)
end)

Window:AddKeybind("Auto Farm", Enum.KeyCode.Q, "Toggle", function(state)
	autoToggle.Set(state, true)
end)

RightSec:AddSlider("WalkSpeed", 16, 200, 16, "", function(val)
	local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = val
	end
end)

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

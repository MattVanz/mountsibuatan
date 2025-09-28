--Create By HikmattXD. 
--Fuck you recode.
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "Mount Sibuatan • HikmatXD.",
    LoadingTitle = "Mount Sibuatan MattTzy.",
    LoadingSubtitle = "by HikmatXD.",
    Theme = "Default",
    ToggleUIKeybind = "K",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = "ZombieAttackScript"
    },
    Discord = {
        Enabled = false,
        Invite = "",
        RememberJoins = true
    },
    KeySystem = false
})

local Tab = Window:CreateTab(" main ", 4483362458)
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local runningConnection
local Toggle
 
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
 
local Slider = Tab:CreateSlider({
   Name = "walkspeed player",
   Range = {16, 500},
   Increment = 1,
   Suffix = "speed",
   CurrentValue = 16,
   Flag = "Slider1",
   Callback = function(Value)
    game:GetService("Players").LocalPlayer.Character.Humanoid.WalkSpeed = (Value)
   end, 
})

Toggle = Tab:CreateToggle({
    Name = "Inf Jump",
    CurrentValue = false,
    Flag = "AutoFarm",
    Callback = function()
        local InfiniteJumpEnabled = true
        game:GetService("UserInputService").JumpRequest:connect(function()
            if InfiniteJumpEnabled then
               game:GetService"Players".LocalPlayer.Character:FindFirstChildOfClass'Humanoid':ChangeState("Jumping")
            end
        end)
    end
})


-- [[ HUSSEIN ELITE SS GUI - TRANSPARENT RED EDITION ]]
-- المطور: حسين 🛡️

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "HusseinElite"

-- إطار اللوحة الأساسي (شفاف وأحمر)
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 450, 0, 300)
Main.Position = UDim2.new(0.5, -225, 0.5, -150)
Main.BackgroundColor3 = Color3.fromRGB(30, 0, 0)
Main.BackgroundTransparency = 0.3 -- شفافية لتعطيك لمسة فخامة
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true

-- قائمة اختيار اللاعبين (ScrollingFrame)
local PlayerList = Instance.new("ScrollingFrame", Main)
PlayerList.Size = UDim2.new(0, 150, 1, 0)
PlayerList.BackgroundColor3 = Color3.fromRGB(50, 0, 0)
PlayerList.BackgroundTransparency = 0.5

-- قائمة الأوامر (اليمين)
local Cmds = Instance.new("Frame", Main)
Cmds.Size = UDim2.new(0, 300, 1, 0)
Cmds.Position = UDim2.new(0, 150, 0, 0)
Cmds.BackgroundTransparency = 1

-- تحديث قائمة اللاعبين
local function UpdatePlayers()
    for _, child in pairs(PlayerList:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
    for _, player in pairs(Players:GetPlayers()) do
        local btn = Instance.new("TextButton", PlayerList)
        btn.Size = UDim2.new(1, 0, 0, 30)
        btn.Text = player.Name
        btn.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
        btn.TextColor3 = Color3.new(1,1,1)
        btn.MouseButton1Click:Connect(function() 
            _G.SelectedPlayer = player.Name 
        end)
    end
end

-- زر تفعيل الـ Backdoor (Require)
local ReqBtn = Instance.new("TextButton", Cmds)
ReqBtn.Size = UDim2.new(0, 280, 0, 40)
ReqBtn.Position = UDim2.new(0, 10, 0, 10)
ReqBtn.Text = "تفعيل Backdoor السحابي"
ReqBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
ReqBtn.MouseButton1Click:Connect(function()
    require(7192763922).load("Husseuin_22")
    print("🛡️ تم تفعيل سكربت حسين الخاص")
end)

-- أزرار التخريب (قتل/طرد/طيران)
local function CreateCmd(name, cmd, yPos)
    local btn = Instance.new("TextButton", Cmds)
    btn.Size = UDim2.new(0, 280, 0, 35)
    btn.Position = UDim2.new(0, 10, 0, yPos)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    btn.MouseButton1Click:Connect(function()
        if _G.SelectedPlayer then
            -- هنا يتم تنفيذ الأمر عبر الثغرة
            local remote = game.ReplicatedStorage:FindFirstChild("Remote")
            if remote then remote:FireServer(cmd, _G.SelectedPlayer) end
        end
    end)
end

CreateCmd("قتل اللاعب (Kill)", "kill", 60)
CreateCmd("طرد اللاعب (Kick)", "kick", 100)
CreateCmd("سرعة خارقة (Speed)", "speed", 140)
CreateCmd("طيران (Fly)", "fly", 180)

UpdatePlayers()
Players.PlayerAdded:Connect(UpdatePlayers)
Players.PlayerRemoving:Connect(UpdatePlayers)

-- [[ HUSSEIN SS ADMIN GUI - NO CHAT NEEDED ]]
-- المطور: حسين 🛡️

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- إنشاء اللوحة
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "HusseinAdmin"

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 300, 0, 350)
Main.Position = UDim2.new(0.5, -150, 0.5, -175)
Main.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Main.Active = true
Main.Draggable = true

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "لوحة تحكم حسين SS 🛡️"
Title.TextColor3 = Color3.fromRGB(50, 200, 50)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 20

local TargetBox = Instance.new("TextBox", Main)
TargetBox.Size = UDim2.new(0, 260, 0, 40)
TargetBox.Position = UDim2.new(0.5, -130, 0, 50)
TargetBox.PlaceholderText = "اكتب اسم الضحية هنا..."
TargetBox.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
TargetBox.TextColor3 = Color3.fromRGB(255, 255, 255)

-- دالة التنفيذ (تعتمد على وجود ثغرة SS في السيرفر)
local function ExecuteSS(command)
    local targetName = TargetBox.Text
    local target = nil
    for _, p in pairs(Players:GetPlayers()) do
        if string.find(string.lower(p.Name), string.lower(targetName)) then
            target = p
            break
        end
    end
    
    if target then
        -- هنا يتم إرسال الأمر للسيرفر
        -- ملاحظة: تأكد أن اسم الـ Remote في اللعبة هو نفسه الذي ستكتبه هنا
        local remote = game.ReplicatedStorage:FindFirstChild("Remote") or game.ReplicatedStorage:FindFirstChild("Handshake")
        if remote then
            remote:FireServer(command, target.Name)
        end
    end
end

-- زر القتل
local KillBtn = Instance.new("TextButton", Main)
KillBtn.Size = UDim2.new(0, 260, 0, 40)
KillBtn.Position = UDim2.new(0.5, -130, 0, 100)
KillBtn.Text = "إعدام (Kill)"
KillBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
KillBtn.MouseButton1Click:Connect(function() ExecuteSS("kill") end)

-- زر التطير (Fling)
local FlingBtn = Instance.new("TextButton", Main)
FlingBtn.Size = UDim2.new(0, 260, 0, 40)
FlingBtn.Position = UDim2.new(0.5, -130, 0, 150)
FlingBtn.Text = "تطير (Fling)"
FlingBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 50)
FlingBtn.MouseButton1Click:Connect(function() ExecuteSS("fling") end)

-- زر إخفاء اللوحة
local CloseBtn = Instance.new("TextButton", Main)
CloseBtn.Size = UDim2.new(0, 260, 0, 30)
CloseBtn.Position = UDim2.new(0.5, -130, 0, 300)
CloseBtn.Text = "إخفاء اللوحة"
CloseBtn.MouseButton1Click:Connect(function() ScreenGui.Enabled = false end)

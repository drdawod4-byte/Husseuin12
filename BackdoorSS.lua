-- [[ HUSSEIN FORCE UI - V2 ]]
-- كود إجباري لظهور اللوحة

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- محاولة إنشاء اللوحة مباشرة بأعلى صلاحيات ممكنة
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HusseinAdmin"
-- استخدام pcall لضمان عدم توقف السكربت
pcall(function()
    if syn and syn.protect_gui then
        syn.protect_gui(ScreenGui)
        ScreenGui.Parent = CoreGui
    else
        ScreenGui.Parent = CoreGui
    end
end)

-- اللوحة الأساسية
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 250, 0, 200)
Main.Position = UDim2.new(0.5, -125, 0.5, -100)
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Main.BorderSizePixel = 2
Main.Active = true
Main.Draggable = true

local Label = Instance.new("TextLabel", Main)
Label.Size = UDim2.new(1, 0, 1, 0)
Label.Text = "لوحة حسين تعمل بنجاح 🛡️"
Label.TextColor3 = Color3.fromRGB(255, 255, 255)
Label.BackgroundTransparency = 1

print("--- [HUSSEIN] اللوحة تم حقنها بنجاح ---")

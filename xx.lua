--[[ 
SHIFTLOCK FOR EXECUTOR DELTA / KRNL
Tombol bulat kecil di kanan-tengah
Work di banyak game yang tidak memaksa camera
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local plr = Players.LocalPlayer
local cam = workspace.CurrentCamera

local shiftlock = false
local yaw = 0

-- GUI
local sg = Instance.new("ScreenGui", plr:WaitForChild("PlayerGui"))
sg.Name = "ShiftLockDelta"

local btn = Instance.new("TextButton", sg)
btn.Size = UDim2.new(0,45,0,45)
btn.Position = UDim2.new(0.95,0,0.5,-22)
btn.AnchorPoint = Vector2.new(0.5,0.5)
btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
btn.Text = "SL"
btn.TextColor3 = Color3.new(1,1,1)
btn.BorderSizePixel = 0

local uic = Instance.new("UICorner", btn)
uic.CornerRadius = UDim.new(1,0) -- bulat

-- SHIFTLOCK FUNCTION
local function EnableShiftLock()
    shiftlock = true
    btn.Text = "ON"
    btn.BackgroundColor3 = Color3.fromRGB(20,120,255)
end

local function DisableShiftLock()
    shiftlock = false
    btn.Text = "SL"
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
end

local function Toggle()
    if shiftlock then
        DisableShiftLock()
    else
        EnableShiftLock()
    end
end

-- Button click
btn.MouseButton1Click:Connect(function()
    Toggle()
end)

-- Keyboard toggle (LeftShift)
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.LeftShift then
        Toggle()
    end
end)

-- Camera follow
RunService.RenderStepped:Connect(function()
    if shiftlock then
        local char = plr.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        -- yaw mengikuti camera
        local look = cam.CFrame.LookVector
        yaw = math.atan2(-look.X, -look.Z)

        -- ubah orientasi karakter mengikuti arah kamera
        hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, yaw, 0)
    end
end)

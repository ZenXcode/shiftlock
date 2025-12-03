--[[ 
SHIFTLOCK DELTA / KRNL (PERMANENT)
Selalu muncul walaupun game refresh / respawn
Tombol neon transparan bulat di kanan tengah
]]

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local plr = Players.LocalPlayer
local cam = workspace.CurrentCamera

-- ANTI-HAPUS (jika game menghapus gui, script membuat lagi)
local function Protect(obj)
    task.spawn(function()
        while task.wait(1) do
            if not obj.Parent then
                obj.Parent = plr:FindFirstChild("PlayerGui") or plr:WaitForChild("PlayerGui")
            end
        end
    end)
end

local function CreateShiftLock()
    local gui = Instance.new("ScreenGui")
    gui.Name = "ShiftLock_PERMA"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.Parent = plr:WaitForChild("PlayerGui")

    Protect(gui)

    local btn = Instance.new("TextButton", gui)
    btn.Size = UDim2.new(0,45,0,45)
    btn.Position = UDim2.new(0.95,0,0.5,-20)
    btn.AnchorPoint = Vector2.new(0.5,0.5)
    btn.BackgroundColor3 = Color3.fromRGB(0,255,255)  -- neon turquoise
    btn.BackgroundTransparency = 0.45  -- transparan
    btn.Text = "SL"
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 16
    btn.BorderSizePixel = 0

    -- Bulat
    Instance.new("UICorner", btn).CornerRadius = UDim.new(1,0)

    -- Glow Neon effect
    local glow = Instance.new("UIStroke", btn)
    glow.Thickness = 2
    glow.Color = Color3.fromRGB(0,255,255)
    glow.Transparency = 0.2

    Protect(btn)

    return btn
end

local button = CreateShiftLock()
local shiftlock = false

local function Enable()
    shiftlock = true
    button.Text = "ON"
    button.BackgroundTransparency = 0.2
end

local function Disable()
    shiftlock = false
    button.Text = "SL"
    button.BackgroundTransparency = 0.45
end

local function Toggle()
    if shiftlock then Disable() else Enable() end
end

-- BUTTON CLICK
button.MouseButton1Click:Connect(function()
    Toggle()
end)

-- TOGGLE WITH LEFTSHIFT
UIS.InputBegan:Connect(function(key, gp)
    if gp then return end
    if key.KeyCode == Enum.KeyCode.LeftShift then Toggle() end
end)

-- SHIFTLOCK BEHAVIOR (safe mode)
RS.RenderStepped:Connect(function()
    if not shiftlock then return end

    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local look = cam.CFrame.LookVector
    local yaw = math.atan2(-look.X, -look.Z)

    hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, yaw, 0)
end)

-- PERMANENT: kalau character respawn ➜ tombol tetap ada
plr.CharacterAdded:Connect(function()
    task.wait(1)
    if not button.Parent then
        button = CreateShiftLock()
    end
end)

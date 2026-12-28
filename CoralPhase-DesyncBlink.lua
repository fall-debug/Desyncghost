-- // CORAL PHASE // FE DESYNC & GHOST BLINK OP //
-- // By fall-debug / AEROCKproject //
-- // Ready for GitHub Upload & Loadstring //

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera

if PlayerGui:FindFirstChild("CoralPhase_UI") then
    PlayerGui.CoralPhase_UI:Destroy()
end

local Config = {
    DesyncEnabled = false,
    DesyncIntensity = 3.5,
    GhostCloneVisual = true,
    BlinkDistance = 18,
    PhaseWalk = false
}

local GhostRig = nil
local LastVisualUpdate = 0

local function ClearGhostRig()
    if GhostRig and GhostRig.Parent then
        GhostRig:Destroy()
    end
    GhostRig = nil
end

local function CreateGhostIndicator(cf)
    if not Config.GhostCloneVisual then
        ClearGhostRig()
        return
    end
    if not GhostRig or not GhostRig.Parent then
        local model = Instance.new("Model")
        model.Name = "CoralGhostMarker"

        local part = Instance.new("Part")
        part.Name = "GhostCore"
        part.Size = Vector3.new(2, 5, 1)
        part.Anchored = true
        part.CanCollide = false
        part.CanTouch = false
        part.CanQuery = false
        part.Material = Enum.Material.ForceField
        part.Color = Color3.fromRGB(220, 35, 55)
        part.Transparency = 0.45
        part.CFrame = cf
        part.Parent = model

        local hl = Instance.new("Highlight")
        hl.FillColor = Color3.fromRGB(220, 35, 55)
        hl.OutlineColor = Color3.fromRGB(255, 215, 85)
        hl.FillTransparency = 0.5
        hl.OutlineTransparency = 0
        hl.Parent = model

        model.Parent = Workspace
        GhostRig = model
    else
        local core = GhostRig:FindFirstChild("GhostCore")
        if core then
            core.CFrame = cf
        end
    end
end

local function PerformGhostBlink()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local startCF = hrp.CFrame
    CreateGhostIndicator(startCF)

    local lookVec = Camera.CFrame.LookVector
    local flatDir = Vector3.new(lookVec.X, 0, lookVec.Z)
    if flatDir.Magnitude > 0.01 then
        flatDir = flatDir.Unit
    else
        flatDir = hrp.CFrame.LookVector
    end

    local targetPos = hrp.Position + (flatDir * Config.BlinkDistance)
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.CFrame = CFrame.new(targetPos, targetPos + flatDir)

    task.delay(0.65, function()
        if not Config.DesyncEnabled then
            ClearGhostRig()
        end
    end)
end

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then
        ClearGhostRig()
        return
    end

    if Config.DesyncEnabled then
        local realCF = hrp.CFrame
        local range = Config.DesyncIntensity
        local offsetX = (math.random() * 2 - 1) * range
        local offsetZ = (math.random() * 2 - 1) * range
        local desyncCF = realCF * CFrame.new(offsetX, 0, offsetZ)

        hrp.CFrame = desyncCF
        if tick() - LastVisualUpdate > 0.08 then
            CreateGhostIndicator(desyncCF)
            LastVisualUpdate = tick()
        end

        RunService.RenderStepped:Wait()
        if hrp and hrp.Parent then
            hrp.CFrame = realCF
        end
    else
        if not Config.PhaseWalk then
            ClearGhostRig()
        end
    end
end)

RunService.Stepped:Connect(function()
    if not Config.PhaseWalk then return end
    local char = LocalPlayer.Character
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.Q then
        PerformGhostBlink()
    end
end)

-- // UI CRIMSON & GOLD (MOBILE OPTIMIZED) //
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CoralPhase_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local MiniPill = Instance.new("TextButton")
MiniPill.Size = UDim2.new(0, 105, 0, 32)
MiniPill.Position = UDim2.new(0.03, 0, 0.2, 0)
MiniPill.BackgroundColor3 = Color3.fromRGB(135, 20, 35)
MiniPill.Text = "PHASE OP [ + ]"
MiniPill.TextColor3 = Color3.fromRGB(255, 215, 90)
MiniPill.Font = Enum.Font.GothamBold
MiniPill.TextSize = 12
MiniPill.Visible = false
MiniPill.Active = true
MiniPill.Draggable = true
MiniPill.Parent = ScreenGui
Instance.new("UICorner", MiniPill).CornerRadius = UDim.new(0, 16)
local MiniStroke = Instance.new("UIStroke", MiniPill)
MiniStroke.Color = Color3.fromRGB(220, 175, 55)
MiniStroke.Thickness = 1.5

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 225, 0, 245)
MainFrame.Position = UDim2.new(0.05, 0, 0.22, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 12, 16)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(220, 175, 55)
MainStroke.Thickness = 1.5

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, 0, 0, 34)
Header.BackgroundColor3 = Color3.fromRGB(135, 20, 35)
Header.Text = "  CORAL PHASE // DESYNC & BLINK"
Header.TextColor3 = Color3.fromRGB(255, 215, 90)
Header.Font = Enum.Font.GothamBold
Header.TextSize = 11
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = MainFrame
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 26, 0, 22)
MinBtn.Position = UDim2.new(1, -31, 0, 6)
MinBtn.BackgroundColor3 = Color3.fromRGB(28, 14, 18)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 215, 90)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 15
MinBtn.Parent = Header
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

MinBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    MiniPill.Visible = true
end)

MiniPill.MouseButton1Click:Connect(function()
    MiniPill.Visible = false
    MainFrame.Visible = true
end)

local function MakeToggle(text, yPos, initial, onToggle)
    local state = initial
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.9, 0, 0, 28)
    Btn.Position = UDim2.new(0.05, 0, 0, yPos)
    Btn.BackgroundColor3 = state and Color3.fromRGB(45, 115, 65) or Color3.fromRGB(36, 30, 38)
    Btn.Text = text .. ": " .. (state and "ON" or "OFF")
    Btn.TextColor3 = Color3.fromRGB(245, 245, 245)
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 12
    Btn.Parent = MainFrame
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        state = not state
        Btn.Text = text .. ": " .. (state and "ON" or "OFF")
        Btn.BackgroundColor3 = state and Color3.fromRGB(45, 115, 65) or Color3.fromRGB(36, 30, 38)
        onToggle(state)
    end)
    return Btn
end

MakeToggle("FE Micro-Desync", 42, false, function(v)
    Config.DesyncEnabled = v
    if not v then ClearGhostRig() end
end)

MakeToggle("Ghost Marker Visual", 76, true, function(v)
    Config.GhostCloneVisual = v
    if not v then ClearGhostRig() end
end)

MakeToggle("Phase Walk (Noclip)", 110, false, function(v)
    Config.PhaseWalk = v
end)

local RangeBtn = Instance.new("TextButton")
RangeBtn.Size = UDim2.new(0.9, 0, 0, 28)
RangeBtn.Position = UDim2.new(0.05, 0, 0, 144)
RangeBtn.BackgroundColor3 = Color3.fromRGB(55, 42, 24)
RangeBtn.Text = "Blink Distance: " .. Config.BlinkDistance .. " Studs"
RangeBtn.TextColor3 = Color3.fromRGB(255, 220, 110)
RangeBtn.Font = Enum.Font.GothamSemibold
RangeBtn.TextSize = 12
RangeBtn.Parent = MainFrame
Instance.new("UICorner", RangeBtn).CornerRadius = UDim.new(0, 6)

local Distances = {12, 18, 28, 40}
local DistIdx = 2
RangeBtn.MouseButton1Click:Connect(function()
    DistIdx = (DistIdx % #Distances) + 1
    Config.BlinkDistance = Distances[DistIdx]
    RangeBtn.Text = "Blink Distance: " .. Config.BlinkDistance .. " Studs"
end)

local BlinkBtn = Instance.new("TextButton")
BlinkBtn.Size = UDim2.new(0.9, 0, 0, 34)
BlinkBtn.Position = UDim2.new(0.05, 0, 0, 182)
BlinkBtn.BackgroundColor3 = Color3.fromRGB(165, 25, 45)
BlinkBtn.Text = "GHOST BLINK NOW [Q]"
BlinkBtn.TextColor3 = Color3.fromRGB(255, 225, 115)
BlinkBtn.Font = Enum.Font.GothamBold
BlinkBtn.TextSize = 13
BlinkBtn.Parent = MainFrame
Instance.new("UICorner", BlinkBtn).CornerRadius = UDim.new(0, 7)
local BlinkStroke = Instance.new("UIStroke", BlinkBtn)
BlinkStroke.Color = Color3.fromRGB(255, 200, 70)
BlinkStroke.Thickness = 1

BlinkBtn.MouseButton1Click:Connect(function()
    PerformGhostBlink()
end)

-- Tombol Quick-Blink Melayang di Sisi Layar HP (Biar gampang dipencet sambil jalan)
local QuickBlink = Instance.new("TextButton")
QuickBlink.Size = UDim2.new(0, 56, 0, 56)
QuickBlink.Position = UDim2.new(0.84, 0, 0.55, 0)
QuickBlink.BackgroundColor3 = Color3.fromRGB(145, 20, 38)
QuickBlink.Text = "BLINK"
QuickBlink.TextColor3 = Color3.fromRGB(255, 215, 85)
QuickBlink.Font = Enum.Font.GothamBold
QuickBlink.TextSize = 12
QuickBlink.Active = true
QuickBlink.Draggable = true
QuickBlink.Parent = ScreenGui
Instance.new("UICorner", QuickBlink).CornerRadius = UDim.new(1, 0)
local QBStroke = Instance.new("UIStroke", QuickBlink)
QBStroke.Color = Color3.fromRGB(220, 175, 55)
QBStroke.Thickness = 2

QuickBlink.MouseButton1Click:Connect(function()
    PerformGhostBlink()
end)

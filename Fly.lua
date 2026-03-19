repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")
local cam = workspace.CurrentCamera

-- Estado global para el fly
getgenv().FLY_ACTIVE = not getgenv().FLY_ACTIVE
getgenv().FLY_SPEED = getgenv().FLY_SPEED or 50

if getgenv().FLY_ACTIVE then
    local bg = Instance.new("BodyGyro", hrp)
    bg.Name = "FLY_BG"
    bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
    bg.P = 9e4

    local bv = Instance.new("BodyVelocity", hrp)
    bv.Name = "FLY_BV"
    bv.MaxForce = Vector3.new(9e9,9e9,9e9)

    hum.PlatformStand = true

    getgenv().FLY_LOOP = RunService.RenderStepped:Connect(function()
        if not getgenv().FLY_ACTIVE then return end

        bg.CFrame = cam.CFrame

        local move = hum.MoveDirection
        local vertical = cam.CFrame.LookVector.Y
        local speed = getgenv().FLY_SPEED

        bv.Velocity = Vector3.new(
            move.X * speed,
            vertical * speed,
            move.Z * speed
        )
    end)

else
    if getgenv().FLY_LOOP then
        getgenv().FLY_LOOP:Disconnect()
    end

    if hum then hum.PlatformStand = false end

    for _, v in pairs(hrp:GetChildren()) do
        if v.Name == "FLY_BG" or v.Name == "FLY_BV" then
            v:Destroy()
        end
    end
end

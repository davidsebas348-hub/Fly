repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")
local cam = workspace.CurrentCamera

getgenv().FLY_SPEED = getgenv().FLY_SPEED or 50
getgenv().FLYING = true

local bg = Instance.new("BodyGyro", hrp)
bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
bg.P = 9e4

local bv = Instance.new("BodyVelocity", hrp)
bv.MaxForce = Vector3.new(9e9,9e9,9e9)

hum.PlatformStand = true

RunService.RenderStepped:Connect(function()
    if not getgenv().FLYING then return end

    bg.CFrame = cam.CFrame

    local move = hum.MoveDirection
    local vertical = cam.CFrame.LookVector.Y

    bv.Velocity = Vector3.new(
        move.X * getgenv().FLY_SPEED,
        vertical * getgenv().FLY_SPEED,
        move.Z * getgenv().FLY_SPEED
    )
end)

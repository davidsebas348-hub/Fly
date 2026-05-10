repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

getgenv().FLY_ACTIVE = not getgenv().FLY_ACTIVE
getgenv().FLY_SPEED = getgenv().FLY_SPEED or 50

local function setupFly()
    local player = Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid")
    local hrp = char:WaitForChild("HumanoidRootPart")
    local cam = workspace.CurrentCamera

    for _, v in pairs(hrp:GetChildren()) do
        if v.Name == "FLY_BG" or v.Name == "FLY_BV" then
            v:Destroy()
        end
    end

    local bg = Instance.new("BodyGyro")
    bg.Name = "FLY_BG"
    bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
    bg.P = 9e4
    bg.Parent = hrp

    local bv = Instance.new("BodyVelocity")
    bv.Name = "FLY_BV"
    bv.MaxForce = Vector3.new(9e9,9e9,9e9)
    bv.Parent = hrp

    hum.PlatformStand = true

    if getgenv().FLY_LOOP then
        getgenv().FLY_LOOP:Disconnect()
    end

    getgenv().FLY_LOOP = RunService.RenderStepped:Connect(function()
        if not getgenv().FLY_ACTIVE then return end
        if not char or not char.Parent then return end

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
end

if getgenv().FLY_ACTIVE then

    setupFly()

    if getgenv().FLY_RESPAWN then
        getgenv().FLY_RESPAWN:Disconnect()
    end

    getgenv().FLY_RESPAWN = Players.LocalPlayer.CharacterAdded:Connect(function()
        if getgenv().FLY_ACTIVE then
            task.wait(0.5)
            setupFly()
        end
    end)

else

    if getgenv().FLY_LOOP then
        getgenv().FLY_LOOP:Disconnect()
        getgenv().FLY_LOOP = nil
    end

    if getgenv().FLY_RESPAWN then
        getgenv().FLY_RESPAWN:Disconnect()
        getgenv().FLY_RESPAWN = nil
    end

    local player = Players.LocalPlayer
    local char = player.Character

    if char then
        local hum = char:FindFirstChild("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")

        if hum then
            hum.PlatformStand = false
        end

        if hrp then
            for _, v in pairs(hrp:GetChildren()) do
                if v.Name == "FLY_BG" or v.Name == "FLY_BV" then
                    v:Destroy()
                end
            end
        end
    end
end

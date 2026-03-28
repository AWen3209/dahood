local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local mt = getrawmetatable(game)
local oldIndex = mt.__index
setreadonly(mt, false)

mt.__index = newcclosure(function(self, idx)
    if not checkcaller() and typeof(self) == "Instance" then
        local s, isPart = pcall(function() return self:IsA("BasePart") end)
        if s and isPart and (idx == "Velocity" or idx == "AssemblyLinearVelocity" or idx == "AssemblyAngularVelocity") then
            local char = LocalPlayer.Character
            if char and self:IsDescendantOf(char) then
                return Vector3.new(0, 0, 0)
            end
        end
    end
    return oldIndex(self, idx)
end)

setreadonly(mt, true)

local function killScripts()
    for _, conn in pairs(getconnections(RunService.Stepped)) do
        local name = debug.getinfo(conn.Function).name
        if name == "stepClamp" or name == "velocityHandler" then
            conn:Disable()
        end
    end
    for _, conn in pairs(getconnections(RunService.Heartbeat)) do
        local name = debug.getinfo(conn.Function).name
        if name == "stepClamp" or name == "velocityHandler" then
            conn:Disable()
        end
    end
end

task.spawn(function()
    while task.wait() do
        killScripts()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        
        if hrp and hum then
            hrp.AssemblyAngularVelocity = Vector3.new(0, 150000, 0)
            
            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0 then
                hrp.AssemblyLinearVelocity = (moveDir * 55) + Vector3.new(0, -15, 0)
            else
                hrp.AssemblyLinearVelocity = Vector3.new(0, -10, 0)
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local stats = LocalPlayer:FindFirstChild("leaderstats")
            if stats then
                if not stats:FindFirstChild("Wanted") then
                    local w = Instance.new("IntValue", stats)
                    w.Name = "Wanted"
                    w.Value = 0
                end
            end
            
            local data = LocalPlayer:FindFirstChild("DataFolder")
            if data then
                local info = data:FindFirstChild("Information")
                if info and not info:FindFirstChild("HouseSave") then
                    local h = Instance.new("StringValue", info)
                    h.Name = "HouseSave"
                    h.Value = "[]"
                end
            end
        end)
    end
end)

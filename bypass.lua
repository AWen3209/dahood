if game.PlaceId ~= 2788229376 then
    task.defer(task.cancel, coroutine.running())
    coroutine.yield()
end

local Players = game:GetService('Players')
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local TextChatService = game:GetService('TextChatService')

for _,v in getconnections(LocalPlayer.Idled) do
    v:Disable()
end

workspace:GetPropertyChangedSignal('FallenPartsDestroyHeight'):Connect(function()
    workspace.FallenPartsDestroyHeight = 0/0
end)

task.spawn(function()
    TextChatService:WaitForChild('ChatWindowConfiguration').Enabled = true
end)

local function onplayer(plr)
    if plr.Parent and plr:IsInGroup(10604500) then
        LocalPlayer:Kick('tranny janny in server')
    end
end
Players.PlayerAdded:Connect(onplayer)
for _,v in Players:GetPlayers() do
    onplayer(v)
end

local function onchar(char)
    local target = char:QueryDescendants('Script > LocalScript')[1]
    while not target do
        char.DescendantAdded:Wait()
        target = char:QueryDescendants('Script > LocalScript')[1]
    end
    target.Enabled = false
end

LocalPlayer.CharacterAdded:Connect(onchar)
do
    local char = LocalPlayer.Character
    if char then
        onchar(char)
    end
end

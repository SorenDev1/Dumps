-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "WorldUtil"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 19
end

function self.getWorldFromPosition(_, p3) -- line: 21
    -- upvalues: Workspace (copy), self (copy)
    local v3 = Workspace:WaitForChild("Map", 10)

    if v3 ~= nil then
        v3 = v3:WaitForChild("Worlds", 10)
    end

    if not v3 then
        return v3
    end

    for _, child in v3:GetChildren() do
        local Origin = child:FindFirstChild("Origin")

        if if Origin == nil then Origin else Origin:IsA("Vector3Value") then
            local v4 = Origin.Value - p3

            if math.abs(v4.X) < self.WORLD_SEPERATION_STUDS / 2 and math.abs(v4.Z) < self.WORLD_SEPERATION_STUDS / 2 then
                return child
            end
        end
    end
end

function self.getPlayersInWorld(p4, p5) -- line: 47
    -- upvalues: Players (copy)
    local Players2 = Players:GetPlayers()
    local t4 = {}
    local n1 = 0

    for v5, player in Players2 do
        local _ = v5 - 1
        local Character = player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local v6 = false

        if Character then
            local v7 = p4:getWorldFromPosition(player.Character.PrimaryPart.Position)

            if v7 ~= nil then
                v7 = v7.Name
            end

            v6 = v7 == p5
        end

        if v6 == true then
            n1 += 1
            t4[n1] = player
        end
    end

    return t4
end

function self.getEntitiesInWorld(p6, p7) -- line: 78
    -- upvalues: EntityUtil (copy)
    local v8 = EntityUtil:getAllEntityInstances()
    local t5 = {}
    local n2 = 0

    for v9, v10 in v8 do
        local _ = v9 - 1
        local v11 = false

        if v10.PrimaryPart then
            local v12 = p6:getWorldFromPosition(v10.PrimaryPart.Position)

            if v12 ~= nil then
                v12 = v12.Name
            end

            v11 = v12 == p7
        end

        if v11 == true then
            n2 += 1
            t5[n2] = v10
        end
    end

    return t5
end

self.WORLD_SEPERATION_STUDS = 8000
self.MAP_WORK_FRAME_BUDGET_SECONDS = 0.012

return {
    WorldUtil = self
}

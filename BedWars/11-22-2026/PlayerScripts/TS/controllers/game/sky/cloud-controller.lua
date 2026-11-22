-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local CloudNoise = RuntimeLib.import(script, script.Parent, "cloud-noise").CloudNoise
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "CloudController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CloudController"
    p1.clouds = {}
    p1.cloudFolder = make("Folder", {
        Name = "Clouds",
        Parent = Workspace
    })
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: KnitClient2 (copy), QueueType (copy), CloudNoise (copy)
    local _, v3 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

    if v3 == QueueType.SURVIVAL or UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value <= Enum.SavedQualitySetting.QualityLevel2.Value then
        return nil
    end

    KnitClient2.Controllers.MapController:getCFrame("center"):andThen(function(p3) -- line: 51
        -- upvalues: p2 (copy), v3 (copy), KnitClient2 (copy), QueueType (copy), CloudNoise (copy)
        p3 = p3 or KnitClient2.Controllers.MapController:getCFramesFolder():GetChildren()[1].Value

        local n1 = 0
        local v5 = false

        while true do
            if v5 then
                n1 += 1
            else
                v5 = true
            end

            if n1 < 80 then
                local n2 = 0
                local v6 = false

                while true do
                    if v6 then
                        n2 += 1
                    else
                        v6 = true
                    end

                    if not (n2 < 80) then
                        break
                    end

                    if CloudNoise[n1 + 1][n2] ~= nil then
                        p2:spawnCloud(n1, v3 == QueueType.LB_ONEBLOCK and -560 or 840, n2, p3.Position)
                    end
                end

                continue
            end

            break
        end
    end)
end

function self.spawnCloud(p4, p5, p6, p7, p8) -- line: 90
    -- upvalues: make (copy)
    local v10 = Vector3.new(150 * (p5 - 40), p6, 150 * (40 - p7)) + p8
    local v11 = make("Part", {
        Size = Vector3.new(150, 65, 150),
        CastShadow = false,
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Material = Enum.Material.Plastic,
        Color = Color3.fromRGB(255, 255, 255),
        TopSurface = Enum.SurfaceType.Smooth,
        Position = v10,
        Parent = p4.cloudFolder
    })

    table.insert(p4.clouds, v11)
end

KnitClient.CreateController(self.new())

return nil

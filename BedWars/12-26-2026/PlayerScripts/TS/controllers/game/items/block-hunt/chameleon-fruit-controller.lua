-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, RandomUtil = out.GameQueryUtil, out.RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "ChameleonFruitController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ChameleonFruitController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: RuntimeLib (copy), RandomUtil (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), PlayerEntity (copy), EntityUtil (copy), ItemType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ItemConsumed:connect(function(p3) -- line: 36
        -- upvalues: p2 (copy), RuntimeLib (copy), RandomUtil (copy), KnitClient (copy), Players (copy), PlayerEntity (copy), EntityUtil (copy), ItemType (copy)
        if p3.itemType ~= ItemType.BLOCK_HUNT_CHAMELEON_FRUIT or not RuntimeLib.instanceof(p3.entity, PlayerEntity) then
            return nil
        end

        local v3 = p3.entity:getPlayer()
        local t4 = {}

        for _, player in Players:GetPlayers() do
            local v4 = KnitClient.Controllers.TeamController:getPlayerTeam(player)
            local v5 = KnitClient.Controllers.TeamController:getPlayerTeam(v3)

            if v4 ~= nil then
                v4 = v4.id
            end

            if v5 ~= nil then
                v5 = v5.id
            end

            if v4 ~= v5 then
                local v6 = EntityUtil:getEntity(player)

                if (if v6 == nil then v6 else v6:getInstance()) and v6:isAlive() then
                    t4[player] = true
                end
            end
        end

        local t5 = {}
        local n1 = 0

        for v7 in t4 do
            n1 += 1
            t5[n1] = v7
        end

        p2:disguiseAsPlayer(v3, RandomUtil.fromList(unpack(t5)))
    end)
end

function self.disguiseAsPlayer(_, p5, p6) -- line: 84
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), Maid (copy), make (copy), WeldUtil (copy)
    local Character = p6.Character

    if not Character then
        return nil
    end

    local Character2 = p5.Character

    if not Character2 then
        return nil
    end

    KnitClient.Controllers.BlockDisguiseController:undisguisePlayer(p5)

    local v8 = Maid.new()
    local v9 = make("Folder", {
        Name = "ExtraCharacterParts",
        Parent = Character2
    })

    v8:GiveTask(v9)

    local v10 = make("Model", {})
    local Children = Character:GetChildren()

    local function v11(p7) -- line: 102
        -- upvalues: v10 (copy)
        if p7:IsA("Humanoid") then
            return nil
        end

        local clone = p7:Clone()
        local Descendants = clone:GetDescendants()

        local function v12(p8) -- line: 108
            if p8:FindFirstAncestorWhichIsA("Accessory") then
                return nil
            end

            if p8:IsA("Motor6D") then
                p8:Destroy()
            end

            if p8:IsA("WeldConstraint") then
                p8:Destroy()
            end

            if p8:IsA("Weld") then
                p8:Destroy()
            end
        end

        for v13, v14 in Descendants do
            v12(v14, v13 - 1, Descendants)
        end

        clone.Parent = v10
    end

    for v15, v16 in Children do
        v11(v16, v15 - 1, Children)
    end

    v10.PrimaryPart = v10:FindFirstChild("HumanoidRootPart")
    v10:PivotTo(Character2:GetPrimaryPartCFrame())

    local Humanoid = v10:FindFirstChildOfClass("Humanoid")

    if Humanoid ~= nil then
        Humanoid:Destroy()
    end

    local HumanoidRootPart = v10:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart ~= nil then
        HumanoidRootPart:Destroy()
    end

    local Animate = v10:FindFirstChild("Animate")

    if Animate ~= nil then
        Animate:Destroy()
    end

    local BodyColors = v10:FindFirstAncestorOfClass("BodyColors")

    if BodyColors ~= nil then
        BodyColors:Destroy()
    end

    for _, descendant in v10:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Massless = true
            descendant.CanCollide = false
            GameQueryUtil:setQueryIgnored(descendant, true)
        end
    end

    v10.Parent = v9

    for _, child in Character2:GetChildren() do
        if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" then
            local v17 = v10:FindFirstChild(child.Name)

            if v17 and v17:IsA("BasePart") then
                for _, descendant in v17:GetDescendants() do
                    if descendant:IsA("Motor6D") and not descendant:FindFirstChildWhichIsA("Accessory") then
                        descendant:Destroy()
                    end
                end

                v17.Parent = v9
                make("Weld", {
                    Part0 = v17,
                    Part1 = child,
                    Parent = v17
                })
            end
        end
    end

    for _, child in v10:GetChildren() do
        child.Parent = v9
    end

    WeldUtil:weldCharacterAccessories(Character2, v9)
end

KnitClient.CreateController(self.new())

return nil

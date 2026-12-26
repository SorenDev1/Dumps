-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "partcache", "out")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, PhysicsService, Players, RunService = services.CollectionService, services.PhysicsService, services.Players, services.RunService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local CharacterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "character", "character-util").CharacterUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "PlayerBlockCollisionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PlayerBlockCollisionController"
    p1.renderedBlockers = {}
    p1.maid = Maid.new()
    p1.blockerFolder = nil
    p1.blockerPartCache = nil
    p1.lastPlayerBlockPosition = nil
    p1.lastPlayerCollisionGroup = nil
    p1.forceUpdateBlockers = false
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: GameQueryUtil (copy), make (copy), out (copy), CollectionService (copy), RunService (copy), Workspace (copy), KnitController (copy), BLOCK_SIZE (copy)
    KnitController.KnitStart(p2)
    p2.blockerFolder = make("Folder", {
        Name = "Blockers",
        Parent = Workspace
    })
    p2.maid:GiveTask(function() -- line: 51
        -- upvalues: p2 (copy)
        local blockerFolder = p2.blockerFolder

        if blockerFolder ~= nil then
            blockerFolder:Destroy()
        end
    end)

    local v3 = make("Part", {
        Name = "BlockerPart",
        Transparency = 1,
        CanTouch = false,
        CanCollide = true,
        CanQuery = false,
        Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE)
    })

    CollectionService:AddTag(v3, "block:no-collision")
    CollectionService:AddTag(v3, "DontBlockSwordRaycast")
    CollectionService:AddTag(v3, "ProjectilesIgnore")
    v3:SetAttribute("BlockEngine_Select_IgnorePlaceMode", true)
    GameQueryUtil:setQueryIgnored(v3, true)
    p2.blockerPartCache = out.new(v3, 16)
    p2.blockerPartCache:SetCacheParent(p2.blockerFolder)
    p2.maid:GiveTask(function() -- line: 72
        -- upvalues: p2 (copy)
        local blockerPartCache = p2.blockerPartCache

        if blockerPartCache ~= nil then
            blockerPartCache:Dispose()
        end
    end)
    p2.maid:GiveTask(RunService.Stepped:Connect(function() -- line: 78
        -- upvalues: p2 (copy)
        p2:updateBlockers()
    end))

    local function v4() -- line: 81
        -- upvalues: p2 (copy)
        p2.forceUpdateBlockers = true
    end

    p2.maid:GiveTask(CollectionService:GetInstanceAddedSignal("block"):Connect(v4))
    p2.maid:GiveTask(CollectionService:GetInstanceRemovedSignal("block"):Connect(v4))
end

function self.updateBlockers(p3) -- line: 87
    -- upvalues: BlockEngine (copy), Players (copy), CharacterUtil (copy)
    local Character = Players.LocalPlayer.Character

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return nil
    end

    local v5 = BlockEngine:getBlockPosition(Character.PrimaryPart.Position)
    local CollisionGroup = Character.PrimaryPart.CollisionGroup

    if CollisionGroup == "" or not CollisionGroup then
        CollisionGroup = "Default"
    end

    if p3.lastPlayerBlockPosition == v5 and p3.lastPlayerCollisionGroup == CollisionGroup and not p3.forceUpdateBlockers then
        return nil
    end

    p3.lastPlayerBlockPosition = v5
    p3.lastPlayerCollisionGroup = CollisionGroup
    p3.forceUpdateBlockers = false

    local t5 = {}
    local t6 = {}
    local v7 = math.round(CharacterUtil.getCharacterScale(Character) * 2)

    if v7 > 1 then
        local v9 = math.round(v7 / 2)
        local n1 = -1
        local v10 = false

        while true do
            if v10 then
                n1 += 1
            else
                v10 = true
            end

            if n1 <= 1 then
                local n2 = -1
                local v11 = false

                while true do
                    if v11 then
                        n2 += 1
                    else
                        v11 = true
                    end

                    if n2 <= 1 then
                        local v13 = p3:getValidBlockAt(v5 + Vector3.new(n1, -v9 - 1, n2), CollisionGroup, t6)
                        local v14 = -v9
                        local v15 = false

                        while true do
                            if v15 then
                                v14 += 1
                            else
                                v15 = true
                            end

                            if not (v14 <= v9) then
                                break
                            end

                            local v16 = v5 + Vector3.new(n1, v14, n2)
                            local v17 = p3:getValidBlockAt(v16, CollisionGroup, t6)

                            if v13 ~= nil and v17 == nil then
                                local v18 = false
                                local v19 = v7 - 1

                                while true do
                                    if v18 then
                                        v19 -= 1
                                    else
                                        v18 = true
                                    end

                                    if v19 > 0 then
                                        if p3:getValidBlockAt(v16 + Vector3.new(0, v19, 0), CollisionGroup, t6) then
                                            t5[v16] = true

                                            local v20 = false
                                            local n3 = 1

                                            while true do
                                                if v20 then
                                                    n3 += 1
                                                else
                                                    v20 = true
                                                end

                                                if not (n3 < v19) then
                                                    break
                                                end

                                                local v21 = v16 + Vector3.new(0, n3, 0)

                                                if not p3:getValidBlockAt(v21, CollisionGroup, t6) then
                                                    t5[v21] = true
                                                end
                                            end

                                            break
                                        end

                                        continue
                                    end

                                    break
                                end
                            end

                            v13 = v17
                        end

                        continue
                    end

                    break
                end

                continue
            end

            break
        end
    end

    local t7 = {}

    for v22, v23 in p3.renderedBlockers do
        if t5[v22] == nil then
            local blockerPartCache = p3.blockerPartCache

            if blockerPartCache ~= nil then
                blockerPartCache:ReturnPart(v23)
            end

            table.insert(t7, v22)
        end
    end

    for v24, v25 in t7 do
        local _ = v24 - 1
        local renderedBlockers = p3.renderedBlockers

        if renderedBlockers[v25] == nil then
        end

        renderedBlockers[v25] = nil
    end

    for v26 in t5 do
        if p3.renderedBlockers[v26] == nil then
            p3:createBlockerPart(v26)
        end
    end
end

function self.createBlockerPart(p4, p5) -- line: 250
    -- upvalues: BlockEngine (copy)
    if not p4.blockerPartCache then
        return nil
    end

    local Part = p4.blockerPartCache:GetPart()

    Part.Position = BlockEngine:getWorldPosition(p5)
    p4.renderedBlockers[p5] = Part
end

function self.getValidBlockAt(_, p7, p8, p9) -- line: 260
    -- upvalues: BlockEngine (copy), PhysicsService (copy), getItemMeta (copy)
    local v27 = BlockEngine:getStore():getBlockAt(p7)

    if v27 then
        local v28 = p9[v27]

        if v28 ~= nil then
            if v28 then
                return v27
            end
        else
            local block = getItemMeta(v27.Name).block

            if block ~= nil then
                block = block.canReplace
            end

            if block then
                p9[v27] = false
            else
                local CanCollide = v27.CanCollide

                if CanCollide then
                    local CollisionGroup = v27.CollisionGroup

                    CanCollide = PhysicsService:CollisionGroupsAreCollidable(CollisionGroup ~= "" and CollisionGroup or "Default", p8)
                end

                if not CanCollide then
                    CanCollide = false

                    for v30, descendant in (v27:GetDescendants()) do
                        local _ = v30 - 1
                        local v31 = descendant:IsA("BasePart") and descendant.CanCollide

                        if v31 then
                            local CollisionGroup = descendant.CollisionGroup

                            v31 = PhysicsService:CollisionGroupsAreCollidable(CollisionGroup ~= "" and CollisionGroup or "Default", p8)
                        end

                        if v31 then
                            CanCollide = true
                            break
                        end

                        CanCollide = false
                    end
                end

                p9[v27] = CanCollide

                if CanCollide then
                    return v27
                end
            end
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchCollectionTag = out.GameQueryUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "partcache", "out")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, PhysicsService, Players, RunService = services.CollectionService, services.PhysicsService, services.Players, services.RunService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local CharacterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "character", "character-util").CharacterUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "PlayerBlockCollisionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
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

function self.KnitStart(p2) -- line: 47
    -- upvalues: GameQueryUtil (copy), WatchCollectionTag (copy), make (copy), out2 (copy), CollectionService (copy), RunService (copy), Workspace (copy), KnitController (copy), BLOCK_SIZE (copy)
    KnitController.KnitStart(p2)
    p2.blockerFolder = make("Folder", {
        Name = "Blockers",
        Parent = Workspace
    })
    p2.maid:GiveTask(function() -- line: 53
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
    p2.blockerPartCache = out2.new(v3, 16)
    p2.blockerPartCache:SetCacheParent(p2.blockerFolder)
    p2.maid:GiveTask(function() -- line: 74
        -- upvalues: p2 (copy)
        local blockerPartCache = p2.blockerPartCache

        if blockerPartCache ~= nil then
            blockerPartCache:Dispose()
        end
    end)
    p2.maid:GiveTask(RunService.Stepped:Connect(function() -- line: 80
        -- upvalues: p2 (copy)
        p2:updateBlockers()
    end))
    p2.maid:GiveTask(WatchCollectionTag("block", function(_) -- line: 83
        -- upvalues: p2 (copy)
        p2.forceUpdateBlockers = true
    end))
    p2.maid:GiveTask(CollectionService:GetInstanceRemovedSignal("block"):Connect(function(_) -- line: 86
        -- upvalues: p2 (copy)
        p2.forceUpdateBlockers = true
    end))
end

function self.updateBlockers(p5) -- line: 90
    -- upvalues: BlockEngine (copy), Players (copy), CharacterUtil (copy)
    local Character = Players.LocalPlayer.Character

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return nil
    end

    local v4 = BlockEngine:getBlockPosition(Character.PrimaryPart.Position)
    local CollisionGroup = Character.PrimaryPart.CollisionGroup

    if p5.lastPlayerBlockPosition == v4 and p5.lastPlayerCollisionGroup == CollisionGroup and not p5.forceUpdateBlockers then
        return nil
    end

    p5.lastPlayerBlockPosition = v4
    p5.lastPlayerCollisionGroup = CollisionGroup
    p5.forceUpdateBlockers = false

    local t5 = {}
    local t6 = {}
    local t7 = {}
    local v6 = math.round(CharacterUtil.getCharacterScale(Character) * 2)

    if v6 ~= nil and v6 > 1 then
        local v8 = math.round(v6 / 2) - 1
        local n1 = -1
        local v9 = false

        while true do
            if v9 then
                n1 += 1
            else
                v9 = true
            end

            if n1 <= 1 then
                local v10 = -1 - v8
                local v11 = false

                while true do
                    if v11 then
                        v10 += 1
                    else
                        v11 = true
                    end

                    if v10 <= v8 + 1 then
                        local n2 = -1
                        local v12 = false

                        while true do
                            if v12 then
                                n2 += 1
                            else
                                v12 = true
                            end

                            if n2 <= 1 then
                                local v13 = v4 + Vector3.new(n1, v10, n2)

                                if p5:getValidBlockAt(v13, CollisionGroup, t7) == nil then
                                    local n3 = 1
                                    local v14 = false

                                    while true do
                                        if v14 then
                                            n3 += 1
                                        else
                                            v14 = true
                                        end

                                        if n3 < v6 then
                                            local v15 = v13 - Vector3.new(0, 1, 0)
                                            local v16 = v13 + Vector3.new(0, n3, 0)
                                            local v17 = p5:getValidBlockAt(v15, CollisionGroup, t7)
                                            local v18 = p5:getValidBlockAt(v16, CollisionGroup, t7)

                                            if v17 ~= nil and v18 ~= nil then
                                                local n4 = 0
                                                local v19 = false

                                                while true do
                                                    if v19 then
                                                        n4 += 1
                                                    else
                                                        v19 = true
                                                    end

                                                    if not (n4 < n3) then
                                                        break
                                                    end

                                                    local v20 = v13 + Vector3.new(0, n4, 0)

                                                    if t6[p5:getVectorString(v20)] == nil then
                                                        local v21 = p5:getValidBlockAt(v20, CollisionGroup, t7)
                                                        local v22 = p5:getVectorString(v20)

                                                        if v21 == nil then
                                                            t5[v22] = true
                                                        end

                                                        t6[v22] = true
                                                    end
                                                end
                                            end

                                            continue
                                        end

                                        break
                                    end
                                end

                                continue
                            end

                            break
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

    local t8 = {}

    for v23, v24 in p5.renderedBlockers do
        if t5[v23] == nil then
            local blockerPartCache = p5.blockerPartCache

            if blockerPartCache ~= nil then
                blockerPartCache:ReturnPart(v24)
            end

            table.insert(t8, v23)
        end
    end

    for v25, v26 in t8 do
        local _ = v25 - 1
        local renderedBlockers = p5.renderedBlockers

        if renderedBlockers[v26] == nil then
        end

        renderedBlockers[v26] = nil
    end

    local function v27(p6) -- line: 243
        -- upvalues: p5 (copy)
        if p5.renderedBlockers[p6] ~= nil then
            return
        end

        local v28 = string.split(p6, ",")

        local function v29(p7) -- line: 248
            return (tonumber(p7))
        end

        local v30 = table.create(#v28)

        for v31, v32 in v28 do
            local _ = v31 - 1

            v30[v31] = tonumber(v32)
        end

        p5:createBlockerPart(Vector3.new(v30[1], v30[2], v30[3]), p6)
    end

    for v37 in t5 do
        v27(v37, v37, t5)
    end
end

function self.createBlockerPart(p8, p9, p10) -- line: 269
    -- upvalues: BlockEngine (copy)
    if not p8.blockerPartCache then
        return nil
    end

    local Part = p8.blockerPartCache:GetPart()

    Part.Position = BlockEngine:getWorldPosition(p9)
    p8.renderedBlockers[p10] = Part
end

function self.getVectorString(_, p12) -- line: 279
    return tostring(p12.X) .. "," .. tostring(p12.Y) .. "," .. tostring(p12.Z)
end

function self.getValidBlockAt(_, p14, p15, p16) -- line: 282
    -- upvalues: BlockEngine (copy), PhysicsService (copy), getItemMeta (copy)
    local v40 = BlockEngine:getStore():getBlockAt(p14)

    if v40 then
        local block = getItemMeta(v40.Name).block

        if block ~= nil then
            block = block.canReplace
        end

        if not block then
            local v41 = p16[v40]

            if v41 ~= nil then
                if v41 then
                    return v40
                end
            else
                local v42 = v40.CanCollide and PhysicsService:CollisionGroupsAreCollidable(v40.CollisionGroup, p15)

                if not v42 then
                    v42 = false

                    for v43, descendant in (v40:GetDescendants()) do
                        local _ = v43 - 1

                        if descendant:IsA("BasePart") and descendant.CanCollide and PhysicsService:CollisionGroupsAreCollidable(descendant.CollisionGroup, p15) then
                            v42 = true
                            break
                        end

                        v42 = false
                    end
                end

                p16[v40] = v42

                if v42 then
                    return v40
                end
            end
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil

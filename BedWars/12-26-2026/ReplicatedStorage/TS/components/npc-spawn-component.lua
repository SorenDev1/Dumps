-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local GameComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameComponent
local Component = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out").Component
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, PhysicsService, Players, ReplicatedStorage = services.CollectionService, services.PhysicsService, services.Players, services.ReplicatedStorage
local RunService, Workspace = services.RunService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local attributes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes")
local NpcAnimationAttr, NpcAutoPlaceAttr, NpcCollectionServiceTag, NpcLookAtPlayerAttr = attributes.NpcAnimationAttr, attributes.NpcAutoPlaceAttr, attributes.NpcCollectionServiceTag, attributes.NpcLookAtPlayerAttr
local NpcLookMinDistanceAttr, NpcNameAttr, NpcScale, NpcSecondaryAnimationAttr = attributes.NpcLookMinDistanceAttr, attributes.NpcNameAttr, attributes.NpcScale, attributes.NpcSecondaryAnimationAttr
local NpcVerticalOffset = attributes.NpcVerticalOffset
local CharacterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "character", "character-util").CharacterUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "attribute-config")
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local SetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").SetAttribute
local attributes2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "billboard", "attributes")
local BillboardAlwaysOnTopAttr, BillboardAutomaticSizeAttr, BillboardMaxSizeAttr, BillboardSizeAttr = attributes2.BillboardAlwaysOnTopAttr, attributes2.BillboardAutomaticSizeAttr, attributes2.BillboardMaxSizeAttr, attributes2.BillboardSizeAttr
local BillboardStudsOffsetAttr, BillboardSubtitleAttr, BillboardTitleAttr = attributes2.BillboardStudsOffsetAttr, attributes2.BillboardSubtitleAttr, attributes2.BillboardTitleAttr

if RunService:IsServer() then
    PhysicsService:RegisterCollisionGroup("NPCs")
    PhysicsService:CollisionGroupSetCollidable("NPCs", "Players", false)
end

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.CLIENT = 0
t1[0] = "CLIENT"
self.SERVER = 1
t1[1] = "SERVER"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 61
        return "NpcSpawnComponent"
    end,
    __index = GameComponent
})

self2.__index = self2

function self2.new(...) -- line: 67
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 71
    -- upvalues: GameComponent (copy), signal (copy), NpcAnimationAttr (copy), NpcAutoPlaceAttr (copy), NpcCollectionServiceTag (copy), NpcLookAtPlayerAttr (copy), NpcLookMinDistanceAttr (copy), NpcNameAttr (copy), NpcScale (copy), NpcSecondaryAnimationAttr (copy), NpcVerticalOffset (copy), v1 (copy)
    GameComponent.constructor(p1)
    p1.npcModelSetup = false
    p1.npcModelSetupSignal = signal.new()
    p1.config = v1.new(p1.instance, {
        NpcNameAttr,
        NpcAutoPlaceAttr,
        NpcAnimationAttr,
        NpcSecondaryAnimationAttr,
        NpcLookAtPlayerAttr,
        NpcLookMinDistanceAttr,
        NpcScale,
        NpcCollectionServiceTag,
        NpcVerticalOffset
    })
end

function self2.setServerVillagerModelCloner(p2, p3) -- line: 77
    -- upvalues: RunService (copy)
    if RunService:IsClient() then
        error("The Villager model cloner can only be configured on the server")
    end

    p2.serverVillagerModelCloner = p3
end

function self2.onStart(p4) -- line: 83
    -- upvalues: RunService (copy), Workspace (copy), self (copy)
    local v5 = p4.attributes.SpawnOnOnly == self.CLIENT
    local v6, v7

    if v5 then
        v6 = RunService:IsServer()
    else
        v7 = RunService:IsClient()
    end

    if (not v5 or v6) and (v5 or v7) or not p4.instance:IsDescendantOf(Workspace) then
        return nil
    end

    if not Workspace:FindFirstChild("NpcContainer") then
        local Folder = Instance.new("Folder")

        Folder.Name = "NpcContainer"
        Folder.Parent = Workspace
    end

    local t7 = {}

    for v8, v9 in p4.config.Values do
        t7[v8] = v9
    end

    for v10, v11 in p4.attributes do
        t7[v10] = v11
    end

    p4.config.Values = t7

    local t8 = {}

    for v12, v13 in p4.config.Values do
        t8[v12] = v13
    end

    for v14, v15 in p4.attributes do
        t8[v14] = v15
    end

    p4.attributes = t8

    if RunService:IsServer() then
        local NpcName = p4.attributes.NpcName

        if NpcName == nil then
            NpcName = "desertMerchant"
        end

        local v16 = p4:getNpcModelFromVillagers(NpcName)

        if p4.npcModel then
            v16:Destroy()
        else
            p4:setNpcModel(v16)
        end
    else
        local NpcName = p4.attributes.NpcName

        if NpcName == nil then
            NpcName = "desertMerchant"
        end

        p4:setNpcModel((p4:getNpcModelFromReplicatedStorage(NpcName)))
    end

    p4.instance.Transparency = 1
end

function self2.getTag(p5) -- line: 145
    return p5.tag
end

function self2.setNametag(p6, p7, p8, p9) -- line: 148
    -- upvalues: CollectionService (copy), PlaceUtil (copy), SetAttribute (copy), BillboardAlwaysOnTopAttr (copy), BillboardAutomaticSizeAttr (copy), BillboardMaxSizeAttr (copy), BillboardSizeAttr (copy), BillboardStudsOffsetAttr (copy), BillboardSubtitleAttr (copy), BillboardTitleAttr (copy)
    local instance = p6.instance

    SetAttribute(instance, BillboardTitleAttr, p7)
    SetAttribute(instance, BillboardSubtitleAttr, p8)

    local v17 = if p9 == nil then p9 else p9.BillboardStudsOffset

    if v17 == nil then
        v17 = Vector3.new(0, if p8 == "" then if PlaceUtil.isLobbyServer() then 6.8 else 5
            elseif p8 then if PlaceUtil.isLobbyServer() then 9.3 else 5
            elseif PlaceUtil.isLobbyServer() then 6.8
            else 5, 0)
    end

    SetAttribute(instance, BillboardStudsOffsetAttr, v17)

    local v19 = if p9 == nil then p9 else p9.BillboardMaxSize

    if v19 == nil then
        v19 = Vector2.new(820, 170)
    end

    SetAttribute(instance, BillboardMaxSizeAttr, v19)

    local v20 = if p9 == nil then p9 else p9.BillboardSize

    if v20 == nil then
        v20 = UDim2.fromScale(10, 2)
    end

    SetAttribute(instance, BillboardSizeAttr, v20)

    local v21 = if p9 == nil then p9 else p9.AlwaysOnTop

    if v21 == nil then
        v21 = true
    end

    SetAttribute(instance, BillboardAlwaysOnTopAttr, v21)

    local v22 = if p9 == nil then p9 else p9.AutomaticSize

    if v22 == nil then
        v22 = false
    end

    SetAttribute(instance, BillboardAutomaticSizeAttr, v22)
    CollectionService:AddTag(instance, "Billboard")
end

function self2.getNpcModel(p10) -- line: 201
    return p10.npcModel
end

function self2.setNpcModel(p11, p12, p13) -- line: 204
    -- upvalues: default (copy), make (copy), scaleModel (copy), CollectionService (copy), CharacterUtil (copy)
    p11.maid:DoCleaning()

    local v23 = p12:WaitForChild("Humanoid", 5)

    if not v23 then
        default.Warn("[NpcSpawnComponent] Timed out waiting for Humanoid in " .. p12:GetFullName())

        return nil
    end

    if p12.PrimaryPart then
        p11.npcModel = p12
        p11.humanoid = v23
        p11.maid:GiveTask(p11.npcModel)

        if not v23:FindFirstAncestorOfClass("Animator") then
            make("Animator", {
                Parent = v23
            })
        end

        if p11.attributes.NpcScale ~= nil then
            scaleModel(p12, p11.attributes.NpcScale)
        end

        for _, child in p12:GetChildren() do
            if child:IsA("LocalScript") then
                child:Destroy()
            end
        end

        local v24 = p11:getSpawnPosition(if p11.attributes.AutomaticPlaceIgnoreHipHeight then 0 else 0.5 * p12.PrimaryPart.Size.Y + v23.HipHeight) + Vector3.new(0, 0.6, 0)

        if p11.attributes.NpcVerticalOffset ~= nil then
            local v25 = Vector3.new(0, p11.attributes.NpcVerticalOffset, 0)

            v24 = v24 - Vector3.new(0, 0.6, 0) + v25
        end

        for _, descendant in p12:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = descendant == p12.PrimaryPart
            end
        end

        p11.npcModel.Parent = p11.instance
        p11.npcModel:PivotTo(v24)

        if p11.attributes.NpcDisableCollisions == true then
            local Descendants = p12:GetDescendants()

            local function v26(p14) -- line: 263
                if not p14:IsA("BasePart") then
                    return
                end

                p14.CollisionGroup = "NPCs"
                p14.CanCollide = false
                p14.CanQuery = false
            end

            for v27, v28 in Descendants do
                local _ = v27 - 1

                if v28:IsA("BasePart") then
                    v28.CollisionGroup = "NPCs"
                    v28.CanCollide = false
                    v28.CanQuery = false
                end
            end
        end

        if p11.attributes.NpcBoxCollision == true and p11.attributes.NpcDisableCollisions == false then
            local clone = p11.npcModel:Clone()

            clone.Name = "NPCHitbox"

            local Descendants = clone:GetDescendants()

            local function v29(p15) -- line: 278
                if not p15:IsA("BasePart") then
                    return
                end

                p15.Transparency = 1
                p15.CanQuery = true
                p15.CanCollide = true
            end

            for v30, v31 in Descendants do
                local _ = v30 - 1

                if v31:IsA("BasePart") then
                    v31.Transparency = 1
                    v31.CanQuery = true
                    v31.CanCollide = true
                end
            end

            clone.Parent = p11.npcModel
            clone:PivotTo(p11.npcModel:GetPivot())
        end

        p11.humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

        if if p13 == nil then p13 else p13.desc then
            p11.humanoid:ApplyDescription(p13.desc)
        end

        if if p13 == nil then p13 else p13.sanitize then
            CharacterUtil.sanitizeBedwarsChar(p11.npcModel, nil)
        end

        local NpcCollectionServiceTag = p11.attributes.NpcCollectionServiceTag

        if NpcCollectionServiceTag ~= "" and NpcCollectionServiceTag then
            CollectionService:AddTag(p11.npcModel, p11.attributes.NpcCollectionServiceTag)
        end

        CollectionService:AddTag(p11.npcModel, "NpcModel")
        p11.npcModelSetup = true
        p11.npcModelSetupSignal:Fire()

        return
    end

    warn("Error setting Npc Model for \"" .. p12.Name .. "\". A primary part is not defined")

    return nil
end

function self2.getSpawnPosition(p16, p17) -- line: 316
    -- upvalues: Players (copy), Workspace (copy)
    if p16.attributes.AutomaticPlace ~= true then
        return p16.instance.CFrame
    end

    local v32 = RaycastParams.new()

    v32.IgnoreWater = true
    v32.FilterType = Enum.RaycastFilterType.Exclude

    local Players2 = Players:GetPlayers()

    local function v33(p18) -- line: 323
        return p18.Character
    end

    local t9 = {}
    local n1 = 0

    for v34, player in Players2 do
        local _ = v34 - 1
        local Character = player.Character

        if Character ~= nil then
            n1 += 1
            t9[n1] = Character
        end
    end

    local t10 = {
        p16.instance
    }
    local v35 = #t10

    table.move(t9, 1, #t9, v35 + 1, t10)
    v32.FilterDescendantsInstances = t10

    local v36 = Workspace:Raycast(p16.instance.Position, Vector3.new(-0, -20, -0, -0), v32)

    if not v36 then
        return p16.instance.CFrame
    end

    local v37 = v36.Position + Vector3.new(0, p17, 0)

    return CFrame.new(v37) * CFrame.Angles(0, math.rad(p16.instance.Orientation.Y), 0)
end

function self2.getNpcModelFromVillagers(_, p20) -- line: 358
    -- upvalues: RunService (copy), self2 (copy)
    if RunService:IsClient() then
        error("You can't get npc model from villagers from the client")
    end

    local serverVillagerModelCloner = self2.serverVillagerModelCloner

    if not serverVillagerModelCloner then
        error("The server Villager model cloner has not been configured")
    end

    local v39 = serverVillagerModelCloner(p20)

    if not v39.PrimaryPart then
        error("Villager " .. p20 .. " has no PrimaryPart")
    end

    local Descendants = v39:GetDescendants()

    local function v40(p21) -- line: 371
        if p21:IsA("BasePart") then
            p21.CastShadow = false
        end
    end

    for v41, v42 in Descendants do
        local _ = v41 - 1

        if v42:IsA("BasePart") then
            v42.CastShadow = false
        end
    end

    return v39
end

function self2.getNpcModelFromReplicatedStorage(_, p23) -- line: 381
    -- upvalues: ReplicatedStorage (copy), RunService (copy)
    if RunService:IsServer() then
        error("Intended for client use")
    end

    local v43 = ReplicatedStorage.Assets:FindFirstChild(p23)

    if not v43 then
        error("Villager " .. p23 .. " not found")
    end

    if not v43:IsA("Model") then
        error("Villager " .. p23 .. " must be of type Model")
    end

    if not v43.PrimaryPart then
        error("Villager " .. p23 .. " has no PrimaryPart")
    end

    local clone = v43:Clone()
    local Descendants = clone:GetDescendants()

    local function v44(p24) -- line: 397
        if p24:IsA("BasePart") then
            p24.CastShadow = false
        end
    end

    for v45, v46 in Descendants do
        local _ = v45 - 1

        if v46:IsA("BasePart") then
            v46.CastShadow = false
        end
    end

    return clone
end

self2.tag = "NpcSpawn"
Reflect.defineMetadata(self2, "identifier", "shared/components/npc-spawn-component@NpcSpawnComponent")
Reflect.defineMetadata(self2, "flamework:implements", { "$:flamework@OnStart" })

local t11 = {
    tag = "NpcSpawn"
}

t11.defaults = {
    AutomaticPlace = true,
    NpcAnimation = "rbxassetid://3338042785",
    NpcLookAtPlayer = false,
    NpcSecondaryAnimation = "rbxassetid://2510196951",
    NpcVerticalOffset = 0,
    SpawnOnOnly = self.SERVER
}
t11.attributes = {
    NpcName = t.optional(t.string),
    AutomaticPlace = t.optional(t.boolean),
    AutomaticPlaceIgnoreHipHeight = t.optional(t.boolean),
    NpcAnimation = t.optional(t.string),
    NpcSecondaryAnimation = t.optional(t.string),
    NpcLookAtPlayer = t.optional(t.boolean),
    NpcLookMinimumDistance = t.optional(t.number),
    NpcScale = t.optional(t.number),
    NpcCollectionServiceTag = t.optional(t.string),
    NpcVerticalOffset = t.optional(t.number),
    NpcDisableCollisions = t.optional(t.boolean),
    NpcBoxCollision = t.optional(t.boolean),
    SpawnOnOnly = t.optional(t.literal(0, 1))
}
t11.instanceGuard = t.instanceIsA("BasePart")
Reflect.decorate(self2, "$c:init@Component", Component, { t11 })

return {
    SpawnContext = self,
    NpcSpawnComponent = self2
}

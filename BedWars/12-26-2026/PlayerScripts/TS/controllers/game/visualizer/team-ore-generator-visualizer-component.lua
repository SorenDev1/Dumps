-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out")
local BaseComponent, Component = out.BaseComponent, out.Component
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scalePart = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Workspace = services.CollectionService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local InstanceCache = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "common", "instance-cache").InstanceCache
local ItemDropCacheSanitizer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "common", "sanitizers", "item-drop-cache-sanitizer").ItemDropCacheSanitizer
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "TeamOreGeneratorVisualizerComponent"
    end,
    __index = BaseComponent
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: BaseComponent (copy), Maid (copy), make (copy), Workspace (copy), InstanceCache (copy), ItemDropCacheSanitizer (copy)
    BaseComponent.constructor(p1)
    p1.droppingItems = {}
    p1.lastDropsClearTime = 0
    p1.nextClearTime = 0

    local v3 = make("Folder", {
        Name = "team-gen-drop-cache-" .. p1.attributes.teamId,
        Parent = Workspace
    })

    p1.dropItemCache = InstanceCache.new(v3, ItemDropCacheSanitizer.new(), 100, 30)
    p1.clearMaid = Maid.new()
    p1.lastDrops = {}
    p1.dropIntervals = {}
end

function self.getTag(_) -- line: 57
    return "TeamOreGeneratorVisualizer"
end

function self.onStart(p3) -- line: 60
    -- upvalues: RuntimeLib (copy), KnitClient (copy), default (copy), CollectionService (copy), ClientSyncEvents (copy), MatchState (copy), default2 (copy)
    CollectionService:GetInstanceRemovedSignal("team-ore-gen-drop:" .. p3.attributes.teamId):Connect(function(_) -- line: 62
        -- upvalues: p3 (copy)
        if not (p3.lastDropsClearTime <= time() + 0.7) then
            return
        end

        p3.clearMaid:DoCleaning()

        local droppingItems = p3.droppingItems

        local function v4(p5) -- line: 66
            return p5.dropTime >= 0.4
        end

        local t4 = {}
        local n1 = 0

        for v5, v6 in droppingItems do
            local _ = v5 - 1

            if v6.dropTime >= 0.4 == true then
                n1 += 1
                t4[n1] = v6
            end
        end

        for v7, v8 in t4 do
            local _ = v7 - 1

            p3.dropItemCache:cacheOrDestroyInstance(v8.drop, v8.drop.Name)
        end

        local droppingItems2 = p3.droppingItems
        local t5 = {}
        local n2 = 0

        for v9, v10 in droppingItems2 do
            local _ = v9 - 1

            if table.find(t4, v10) == nil == true then
                n2 += 1
                t5[n2] = v10
            end
        end

        p3.droppingItems = t5
        p3.lastDropsClearTime = time()
    end)
    CollectionService:GetInstanceAddedSignal("team-ore-gen-drop:" .. p3.attributes.teamId):Connect(function(p6) -- line: 105
        -- upvalues: p3 (copy)
        local Name = p6.Name
        local v11 = p3.lastDrops[Name]

        if v11 ~= nil then
            v11.confirmationTime = time()
        else
            p3.lastDrops[Name] = {
                time = 0,
                confirmationTime = time()
            }
        end

        p3.clearMaid:GiveTask(p6:GetAttributeChangedSignal("Amount"):Connect(function() -- line: 118
            -- upvalues: p6 (copy), Name (copy), p3 (copy)
            local Amount = p6:GetAttribute("Amount")

            if Amount == nil then
                Amount = 0
            end

            if Amount > 1 then
                local v12 = p3.lastDrops[Name]

                if v12 then
                    v12.confirmationTime = time()
                end
            end
        end))
    end)
    default2.Client:Get("TeamGenDropSpeedsUpdate"):Connect(function(p7) -- line: 132
        -- upvalues: p3 (copy)
        if p7.id ~= p3.attributes.id then
            return
        end

        for v13, v14 in p7.dropSpeeds do
            p3.dropIntervals[v13] = v14
        end
    end)
    default2.Client:Get("GetTeamGenDropSpeeds"):CallServerAsync(p3.attributes.id, p3.attributes.teamId):andThen(function(p8) -- line: 147
        -- upvalues: p3 (copy)
        if p8 == nil then
            return
        end

        for v15, v16 in p8 do
            p3.dropIntervals[v15] = v16
        end
    end)

    local function v17() -- line: 162
        -- upvalues: p3 (copy), RuntimeLib (copy), default (copy), default2 (copy)
        RuntimeLib.Promise.retryWithDelay(function() -- line: 163
            -- upvalues: p3 (copy), RuntimeLib (copy), default2 (copy)
            return RuntimeLib.Promise.new(function(p9, p10) -- line: 164
                -- upvalues: p3 (copy), default2 (copy)
                if next(p3.dropIntervals) ~= nil then
                    return p9()
                end

                local v18, v19 = default2.Client:Get("GetTeamGenDropSpeeds"):CallServerAsync(p3.attributes.id, p3.attributes.teamId):timeout(5):await()

                if not v18 then
                    return p10("Failed to get team gen drop intervals")
                end

                if not v19 or next(v19) == nil then
                    return p10("Received empty result when getting team gen drop intervals")
                end

                for v20, v21 in v19 do
                    p3.dropIntervals[v20] = v21
                end

                return p9()
            end)
        end, 6, 10):catch(function(p11) -- line: 187
            -- upvalues: p3 (copy), default (copy)
            return default.Warn("Failed to set team gen " .. p3.attributes.id .. " with drop intervals with reason: " .. tostring(p11))
        end)
    end

    if KnitClient.Controllers.MatchController:getMatchState() == MatchState.PRE then
        ClientSyncEvents.MatchStateChange:connect(function(p12) -- line: 192
            -- upvalues: v17 (copy), MatchState (copy)
            if p12.matchState == MatchState.RUNNING then
                v17()
            end
        end)
    else
        v17()
    end
end

function self.onTick(p13) -- line: 201
    local v22 = time()
    local lastDrops = p13.lastDrops

    local function v23(p14, p15) -- line: 205
        -- upvalues: p13 (copy), v22 (copy)
        local v24 = p13.dropIntervals[p15]
        local v25
        local v26 = v24

        if v24 == 0 then
        elseif v24 == v24 and v24 then
            v25 = v24 <= v22 - p14.time and v22 - p14.confirmationTime < 2
            v26 = v25
        end

        if v26 ~= 0 and v26 == v26 and v26 then
            local v27 = p13:dropItem(p15)

            table.insert(p13.droppingItems, {
                drop = v27,
                dropTime = time()
            })
            p14.time = v22
        end
    end

    for v28, v29 in lastDrops do
        v23(v29, v28, lastDrops)
    end

    if p13.nextClearTime < v22 then
        local t7 = {}
        local droppingItems = p13.droppingItems
        local t8 = {}
        local n3 = 0

        for v30, v31 in droppingItems do
            local _ = v30 - 1
            local v32 = (v31.drop.CFrame.Position - p13.attributes.position).Magnitude >= 4

            if v32 and t7[v31.drop.Name] == nil then
                v32 = false
                t7[v31.drop.Name] = true
            end

            if v32 == true then
                n3 += 1
                t8[n3] = v31
            end
        end

        local function v33(p16) -- line: 260
            return p16.drop
        end

        local v35 = table.create(#t8)

        for v36, v37 in t8 do
            local _ = v36 - 1

            v35[v36] = v37.drop
        end

        local droppingItems2 = p13.droppingItems
        local t9 = {}
        local n4 = 0

        for v38, v39 in droppingItems2 do
            local _ = v38 - 1
            local drop = v39.drop

            if table.find(v35, drop) == nil == true then
                n4 += 1
                t9[n4] = v39
            end
        end

        p13.droppingItems = t9

        for v40, v41 in v35 do
            local _ = v40 - 1

            p13.dropItemCache:cacheOrDestroyInstance(v41, v41.Name)
        end

        p13.nextClearTime = v22 + 2
    end

    local droppingItems = p13.droppingItems

    local function v42(p17) -- line: 296
        -- upvalues: p13 (copy)
        local v44 = math.clamp(time() - p17.dropTime, 0, 1)

        if v44 == 1 then
            return nil
        end

        local v47 = p13.attributes.position.Y - 7 + math.clamp(8 - math.pow(21, v44), 0, 7)
        local v48 = p17.drop.CFrame.Position.Y - v47
        local CFrame = p17.drop.CFrame
        local v49 = Vector3.new(0, v48, 0)

        p17.drop.CFrame = CFrame - v49
    end

    for v50, v51 in droppingItems do
        v42(v51, v50 - 1, droppingItems)
    end
end

function self.dropItem(p18, p19) -- line: 318
    -- upvalues: GameQueryUtil (copy), make (copy), scalePart (copy), Workspace (copy), getItemMeta (copy), ItemUtil (copy), WeldUtil (copy)
    local v52 = p18.dropItemCache:getInstance(p19)

    if v52 then
        v52.Size = Vector3.new(1, 1, 1)
        v52.Anchored = true
        v52.CanCollide = false
        v52.CanTouch = false
        v52.CFrame = CFrame.new(p18.attributes.position)
        v52.Transparency = 1;
        (v52:FindFirstChild("Handle") or v52:FindFirstChild("HandleParent")).CFrame = v52.CFrame + Vector3.new(0, 1.5, 0)
    else
        local v53 = not not getItemMeta(p19).armor
        local v54 = ItemUtil.createItemInstance(p19)
        local clone = v54:FindFirstChild("Handle"):Clone()
        local v55 = false

        for v56, descendant in (clone:GetDescendants()) do
            local _ = v56 - 1

            if descendant:IsA("Bone") then
                v55 = true
            end

            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
                descendant.CanTouch = false
                descendant.Massless = true
                GameQueryUtil:setQueryIgnored(descendant, false)
            end
        end

        clone.CanCollide = false
        clone.CanTouch = false
        clone.Massless = true
        GameQueryUtil:setQueryIgnored(clone, false)

        local Model = Instance.new("Model")

        clone:Clone().Parent = Model

        local ExtentsSize = Model:GetExtentsSize()

        if (ExtentsSize.X > 2.5 or ExtentsSize.Y > 2.5 or ExtentsSize.Z > 3.5) and not v53 then
            scalePart(clone, 0.5)

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("BasePart") then
                    WeldUtil:weldPartsWithJoint(clone, descendant, "Weld")
                end
            end
        end

        Model:Destroy()
        v52 = make("Part", {
            Size = Vector3.new(1, 1, 1),
            Anchored = true,
            CanCollide = false,
            CanTouch = false,
            Transparency = 1,
            Name = v54.Name,
            CFrame = CFrame.new(p18.attributes.position)
        })

        local position = p18.attributes.position

        clone.CFrame = CFrame.new(position + Vector3.new(0, 1.5, 0))

        if v55 then
            clone.Parent = make("Model", {
                Name = "HandleParent",
                Parent = v52
            })
        else
            clone.Parent = v52
        end

        make("Weld", {
            Part0 = clone,
            Part1 = v52,
            Parent = clone
        })
    end

    assert(v52)
    v52.CollisionGroup = "ItemDrops"
    v52.Parent = Workspace

    return v52
end

Reflect.defineMetadata(self, "identifier", "client/controllers/game/visualizer/team-ore-generator-visualizer-component@TeamOreGeneratorVisualizerComponent")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart", "$:flamework@OnTick" })
Reflect.decorate(self, "$c:init@Component", Component, {
    {
        tag = "TeamOreGeneratorVisualizer",
        refreshAttributes = true,
        defaults = {},
        attributes = {
            id = t.string,
            teamId = t.string,
            position = t.Vector3
        }
    }
})

return {
    TeamOreGeneratorVisualizerComponent = self
}

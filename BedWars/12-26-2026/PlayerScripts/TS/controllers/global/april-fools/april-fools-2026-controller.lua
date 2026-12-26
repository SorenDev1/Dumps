-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "collection-util").WatchCollectionTag
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "player-util").WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out", "sync-event-priority").SyncEventPriority
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AprilFools2026 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "april-fools", "april-fools-2026").AprilFools2026
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "AprilFools2026Controller"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AprilFools2026Controller"
    p1.bedSkinMap = {}
    p1.matchStarted = false
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: WatchCollectionTag (copy), WatchCharacter (copy), KnitClient2 (copy), SyncEventPriority (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AprilFools2026 (copy), MatchState (copy), default2 (copy), StatefulEntityTag (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if not AprilFools2026.ENABLED then
        return nil
    end

    default2.Client:Get("SendPlayerBedSkin"):Connect(function(p3) -- line: 50
        -- upvalues: p2 (copy), PlaceUtil (copy)
        p2.bedSkinMap[p3.player] = {
            bedSkin = p3.bedSkin,
            color = p3.color
        }

        local IsBed = p3.player:GetAttribute("IsBed")

        if IsBed == 0 then
            IsBed = false
        elseif IsBed ~= IsBed or IsBed == "" then
            IsBed = false
        end

        if (not IsBed or p3.player:GetAttribute("IsBedSkin") ~= p3.bedSkin) and (PlaceUtil.isLobbyServer() or p2.matchStarted) then
            local Character = p3.player.Character

            if Character then
                task.spawn(function() -- line: 67
                    -- upvalues: p3 (copy), Character (copy), p2 (copy)
                    if not p3.player:HasAppearanceLoaded() then
                        p3.player.CharacterAppearanceLoaded:Wait()
                    end

                    p2:turnPlayerIntoBed(p3.player, Character)
                end)
            end
        end
    end)

    if PlaceUtil.isLobbyServer() then
        WatchCharacter(function(p4, p5) -- line: 78
            -- upvalues: p2 (copy)
            task.spawn(function() -- line: 79
                -- upvalues: p4 (copy), p5 (copy), p2 (copy)
                if not p4:HasAppearanceLoaded() then
                    p4.CharacterAppearanceLoaded:Wait()
                end

                p2:turnPlayerIntoBed(p4, p5)
            end)
        end)
    end

    ClientSyncEvents.MatchStateChange:setPriority(SyncEventPriority.MONITOR):connect(function(p6) -- line: 87
        -- upvalues: p2 (copy), WatchCollectionTag (copy), WatchCharacter (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), MatchState (copy), default2 (copy), StatefulEntityTag (copy)
        if p6.matchState ~= MatchState.RUNNING then
            return nil
        end

        local v3 = KnitClient2.Controllers.MatchController:getQueueMeta()

        if not v3 or v3.rankCategory then
            return nil
        end

        p2.matchStarted = true
        WatchCharacter(function(p7, p8) -- line: 101
            -- upvalues: p2 (copy)
            task.spawn(function() -- line: 102
                -- upvalues: p7 (copy), p8 (copy), p2 (copy)
                if not p7:HasAppearanceLoaded() then
                    p7.CharacterAppearanceLoaded:Wait()
                end

                p2:turnPlayerIntoBed(p7, p8)
            end)
        end)

        for v4, v5 in (KnitClient2.Controllers.TeamController:getTeams()) do
            local _ = v4 - 1
            local id = v5.id

            p2:turnShopkeeperIntoBed("item_shop", id)
            p2:turnShopkeeperIntoBed("upgrade_shop", id)
        end

        WatchCollectionTag("armor", function(p9) -- line: 120
            if p9:GetAttribute("ArmorSlot") ~= 0 then
                p9:Destroy()
            end
        end)
        default2.Client:Get("PillowHitEffect"):Connect(function(p10) -- line: 127
            -- upvalues: ReplicatedStorage (copy), Workspace (copy)
            local clone = ReplicatedStorage.Assets.Effects.SmallWhiteFeatherEffect:Clone()

            clone.Parent = Workspace
            clone:PivotTo(p10.position)

            if clone ~= nil then
                local Children = clone:GetChildren()

                local function v6(p11) -- line: 134
                    if p11:IsA("ParticleEmitter") then
                        p11.LightEmission = 1
                        p11:Emit(10)
                    end
                end

                for v7, v8 in Children do
                    local _ = v7 - 1

                    if v8:IsA("ParticleEmitter") then
                        v8.LightEmission = 1
                        v8:Emit(10)
                    end
                end
            end

            task.delay(4, function() -- line: 144
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
        WatchCollectionTag("GameEntity_" .. StatefulEntityTag.GOLEM_BOSS, function(p12) -- line: 149
            -- upvalues: p2 (copy)
            local Body = p12:FindFirstChild("Body")

            if not Body then
                return nil
            end

            local Children = p12:GetChildren()

            local function v9(p13) -- line: 155
                if p13:IsA("MeshPart") then
                    if p13.Name == "WingNeon" then
                        p13.Material = Enum.Material.Neon
                        p13.Color = Color3.fromRGB(171, 124, 53)
                    else
                        p13:SetAttribute("TransparencyOverride", 1)
                        p13.Transparency = 1
                    end
                end
            end

            for v10, v11 in Children do
                v9(v11, v10 - 1, Children)
            end

            p2:createBedModel("0", p12, Body, {
                scale = 3,
                bedTransparency = 0.5,
                bedMaterial = Enum.Material.Neon,
                bedColor = Color3.fromRGB(171, 124, 53)
            })
        end)
        WatchCollectionTag("GameEntity_" .. StatefulEntityTag.DIAMOND_GUARDIAN, function(p14) -- line: 177
            -- upvalues: p2 (copy)
            local RootPart = p14:FindFirstChild("RootPart")

            if not RootPart then
                return nil
            end

            local Children = p14:GetChildren()

            local function v12(p15) -- line: 183
                if p15:IsA("MeshPart") then
                    p15:SetAttribute("TransparencyOverride", 1)
                    p15.Transparency = 1
                end
            end

            for v13, v14 in Children do
                local _ = v13 - 1

                if v14:IsA("MeshPart") then
                    v14:SetAttribute("TransparencyOverride", 1)
                    v14.Transparency = 1
                end
            end

            p2:createBedModel("0", p14, RootPart, {
                bedMaterial = Enum.Material.Neon,
                bedColor = Color3.fromRGB(0, 157, 157),
                blanketColor = Color3.fromRGB(255, 131, 8)
            })
        end)
    end)
end

function self.turnPlayerIntoBed(p16, p17, p18) -- line: 200
    -- upvalues: default (copy), Workspace (copy), GamePlayerUtil (copy)
    local v15 = GamePlayerUtil.getGamePlayer(p17):getTeamId()

    if v15 == nil then
        v15 = "0"
    end

    local v16 = p18:WaitForChild("Head", 5)

    if not (if v16 == nil then v16 else v16:IsA("BasePart")) then
        if p17.Character == p18 and p18:IsDescendantOf(Workspace) then
            default.Warn("[AprilFools2026Controller] Head was unavailable for player " .. p17.Name .. ".")
        end

        return nil
    end

    local v17 = p16.bedSkinMap[p17]

    if v17 ~= nil then
        v17 = v17.bedSkin
    end

    local v18 = p16.bedSkinMap[p17]

    if v18 ~= nil then
        v18 = v18.color
    end

    p16:createBedModel(v15, p18, v16, {
        bedSkin = v17,
        color = v18
    })

    local Children = p18:GetChildren()

    local function v19(p19) -- line: 239
        if p19.Name == "3DClothing" then
            local Children = p19:GetChildren()

            local function v20(p20) -- line: 242
                if p20.Name ~= "Welding" then
                    p20:Destroy()
                end

                if p20.Name == "Head" then
                    local Descendants = p20:GetDescendants()

                    local function v21(p21) -- line: 248
                        if p21:IsA("BasePart") then
                            p21:Destroy()
                        end
                    end

                    for v22, v23 in Descendants do
                        local _ = v22 - 1

                        if v23:IsA("BasePart") then
                            v23:Destroy()
                        end
                    end
                end
            end

            for v24, v25 in Children do
                v20(v25, v24 - 1, Children)
            end
        end

        if p19:IsA("BasePart") or p19:IsA("MeshPart") then
            p19.Transparency = 1
        end

        if p19:IsA("Accessory") and p19:GetAttribute("InvItem") ~= true then
            local v26 = p19:FindFirstChild("AccessoryWeld", true)

            if v26 ~= nil then
                v26 = v26.Part1

                if v26 ~= nil then
                    v26 = v26.Name
                end
            end

            if v26 ~= "Head" then
                p19:Destroy()
            end
        end
    end

    for v27, v28 in Children do
        v19(v28, v27 - 1, Children)
    end

    p17:SetAttribute("IsBed", true)
    p17:SetAttribute("IsBedSkin", v17)
    print("[APRIL FOOLS] Turning " .. p17.Name .. " into bed" .. (if v17 then " (" .. v17 .. ")" else ""))
end

function self.turnShopkeeperIntoBed(p22, p23, p24) -- line: 286
    -- upvalues: default (copy), KnitClient2 (copy), CollectionService (copy)
    local v29 = KnitClient2.Controllers.ShopkeeperController:getShopkeeperModel(p23, p24)

    if v29 then
        local v30 = v29:WaitForChild("Head", 5)

        if if v30 == nil then v30 else v30:IsA("BasePart") then
            local Parent = v29.Parent

            if not Parent then
                return nil
            end

            Parent.Transparency = 1
            p22:createBedModel(p24, v29, v30, {
                scale = 1.1,
                bedSkin = CollectionService:GetTagged("bed:" .. p24)[1]:GetAttribute("BedSkin")
            })

            local Children = v29:GetChildren()

            local function v31(p25) -- line: 312
                if p25.Name == "3D Clothing" then
                    local Children = p25:GetChildren()

                    local function v32(p26) -- line: 315
                        if p26.Name ~= "Mesh/Head" and p26.Name ~= "Mesh/Mustach" and p26.Name ~= "Weld" then
                            p26:Destroy()
                        end
                    end

                    for v33, v34 in Children do
                        local _ = v33 - 1

                        if v34.Name ~= "Mesh/Head" and v34.Name ~= "Mesh/Mustach" and v34.Name ~= "Weld" then
                            v34:Destroy()
                        end
                    end
                end

                if (p25:IsA("Part") or p25:IsA("MeshPart")) and p25.Name ~= "Head" then
                    p25.Transparency = 1
                end
            end

            for v35, v36 in Children do
                v31(v36, v35 - 1, Children)
            end

            return
        end

        default.Warn("[AprilFools2026Controller] Head was unavailable for " .. p23 .. " on team " .. p24 .. ".")
    end

    return nil
end

function self.createBedModel(_, p28, p29, p30, p31) -- line: 334
    -- upvalues: KnitClient (copy), KnitClient2 (copy), make (copy), scaleModel (copy), ReplicatedStorage (copy), ItemSkinType (copy)
    local v37 = if p31 == nil then p31 else p31.bedSkin
    local v38

    if v37 then
        v38 = ReplicatedStorage.Assets.Blocks:FindFirstChild(p31.bedSkin)

        if v38 ~= nil then
            v38 = v38:Clone()
        end
    else
        v38 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p28, nil, if p31 == nil then p31 else p31.color)
    end

    if not v38 then
        return nil
    end

    local AprilFoolsBed = p29:FindFirstChild("AprilFoolsBed")

    if AprilFoolsBed ~= nil then
        AprilFoolsBed:Destroy()
    end

    if if p31 == nil then p31 else p31.bedSkin then
        local Descendants = v38:GetDescendants()

        local function v40(p32) -- line: 369
            -- upvalues: p28 (copy), p31 (copy), KnitClient2 (copy)
            if not (p32:IsA("MeshPart") or p32:IsA("SurfaceAppearance")) then
                return
            end

            local v41 = KnitClient2.Controllers.TeamController:getTeamById(p28)

            if v41 ~= nil then
                v41 = v41.color
            end

            if v41 ~= nil then
                p32.Color = v41

                return
            end

            local v42 = p31

            if p31 ~= nil then
                v42 = p31.color
            end

            if v42 ~= nil then
                p32.Color = v42
            else
                p32.Color = Color3.fromRGB(0, 0, 0)
            end
        end

        for v43, v44 in Descendants do
            v40(v44, v43 - 1, Descendants)
        end
    end

    v38.Name = "AprilFoolsBed"
    v38:PivotTo(p30:GetPivot() * CFrame.Angles(1.5707963267948966, 0, -3.141592653589793))
    v38:PivotTo(CFrame.new(p29:GetPivot().Position) * v38:GetPivot().Rotation)
    v38:PivotTo(v38:GetPivot() * CFrame.new(0, -0.5, -1.35))
    v38:SetAttribute("TransparencyOverride", 0)

    local Descendants = v38:GetDescendants()

    local function v45(p33) -- line: 408
        if p33:IsA("BasePart") then
            p33.Massless = true
        end
    end

    for v46, v47 in Descendants do
        local _ = v46 - 1

        if v47:IsA("BasePart") then
            v47.Massless = true
        end
    end

    v38.Parent = p29

    if (if p31 == nil then p31 else p31.bedSkin) == ItemSkinType.BED_PRESENT then
        local v48 = v38:FindFirstChild("Lights", true)

        if v48 ~= nil then
            v48:Destroy()
        end
    end

    local v49 = v38:FindFirstChild("Carpet", true)

    if v49 ~= nil then
        v49:Destroy()
    end

    local v50 = if p31 == nil then p31 else p31.scale

    if v50 ~= 0 and v50 == v50 and v50 then
        scaleModel(v38, p31.scale)
    end

    local Root = v38:FindFirstChild("Root")

    if Root then
        Root:SetAttribute("TransparencyOverride", 1)
        Root.Anchored = false
        Root.CanCollide = false
        Root.CanQuery = false
        make("WeldConstraint", {
            Part0 = p30,
            Part1 = Root,
            Parent = Root
        })
    end

    if Root ~= nil then
        local Children = Root:GetChildren()

        local function v51(p34) -- line: 454
            -- upvalues: p31 (copy), Root (copy), make (copy)
            p34:SetAttribute("TransparencyOverride", 0)

            local v52 = false
            local v53 = false
            local v54 = false
            local v55 = false
            local v56 = false

            if p34:IsA("MeshPart") then
                v52 = true
            else
                v56 = true
            end

            if v52 then
                p34.Anchored = false
                p34.CanCollide = false
                p34.CanQuery = false
                make("WeldConstraint", {
                    Part0 = p34,
                    Part1 = Root,
                    Parent = Root
                })

                if p34.Name == "Bed" then
                    v53 = true
                else
                    v56 = false
                end
            end

            v52 = false

            local v57, v58

            if v53 then
                v57 = p31

                if p31 ~= nil then
                    v52 = true
                else
                    v58 = p31
                    v54 = true
                end
            end

            v53 = false

            if v52 then
                v58 = v57.bedColor
                v54 = true
            end

            v52 = false

            if v54 then
                if v58 then
                    v52 = true
                else
                    v53 = true
                end
            end

            v54 = false

            local v59, v60

            if v52 then
                v59 = p31

                if p31 ~= nil then
                    v54 = true
                else
                    v60 = p31
                    v55 = true
                end
            end

            if v54 then
                v60 = v59.bedColor
                v55 = true
            end

            v54 = false

            if v55 then
                v53 = true
                p34.Color = v60
            end

            v55 = false

            local v61, v62

            if v53 then
                v61 = p31

                if p31 ~= nil then
                    v55 = true
                else
                    v62 = p31
                    v54 = true
                end
            end

            v53 = false

            if v55 then
                v62 = v61.bedMaterial
                v54 = true
            end

            v55 = false

            if v54 then
                if v62 then
                    v55 = true
                else
                    v53 = true
                end
            end

            v54 = false

            if v55 then
                v53 = true
                p34.Material = p31.bedMaterial
            end

            v55 = false

            local v63, v64

            if v53 then
                v63 = p31

                if p31 ~= nil then
                    v55 = true
                else
                    v64 = p31
                    v54 = true
                end
            end

            if v55 then
                v64 = v63.bedTransparency
                v54 = true
            end

            v55 = false

            if v54 then
                if v64 == 0 then
                    v56 = false
                else
                    v55 = true
                end
            end

            v54 = false

            if v55 then
                if v64 == v64 then
                    v54 = true
                else
                    v56 = false
                end
            end

            v55 = false

            if v54 then
                if v64 then
                    v55 = true
                else
                    v56 = false
                end
            end

            if v55 then
                p34.Transparency = p31.bedTransparency
                v56 = false
                p34:SetAttribute("TransparencyOverride", p31.bedTransparency)
            end

            if v56 or p34.Name ~= "Blanket" then
                return
            end

            local v65 = p31

            if p31 ~= nil then
                v65 = p31.blanketColor
            end

            if v65 then
                local v66 = p31

                p34.Color = if p31 ~= nil then p31.blanketColor else v66
            end

            local v67 = p31

            if p31 ~= nil then
                v67 = p31.blanketMaterial
            end

            if v67 then
                p34.Material = p31.blanketMaterial
            end
        end

        for v68, v69 in Children do
            v51(v69, v68 - 1, Children)
        end
    end

    return v38
end

KnitClient.CreateController(self.new())

return nil

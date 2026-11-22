-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, WatchCollectionTag, WatchPlayer = out.ColorUtil, out.DeviceUtil, out.WatchCollectionTag, out.WatchPlayer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getCreativeGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "creative-gadget", "creative-gadget-util").getCreativeGadgetMeta
local GamemodeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gamemode", "gamemode-type").GamemodeType
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "CreativeGadgetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "CreativeGadgetController"
    p1.gamemodeRemotes = default.Client:GetNamespace("Gamemode")
    p1.promptMap = {}
    p1.creativeGadgetData = {}
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: DeviceUtil (copy), WatchCollectionTag (copy), WatchPlayer (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), KnitController (copy), GamemodeType (copy), getItemMeta (copy)
    KnitController.KnitStart(p2)
    WatchPlayer(function(p3) -- line: 46
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        if p3 ~= Players.LocalPlayer then
            return nil
        end

        p2:toggleGadgetVisibility(KnitClient.Controllers.GamemodeController:isLocalPlayerInCreativeMode())
    end)
    p2.gamemodeRemotes:OnEvent("GamemodeUpdate", function(p4) -- line: 52
        -- upvalues: p2 (copy), Players (copy), GamemodeType (copy)
        if p4.player ~= Players.LocalPlayer then
            return nil
        end

        p2:toggleGadgetVisibility(p4.gamemode == GamemodeType.CREATIVE)
    end)
    WatchCollectionTag("CreativeGadget", function(p5) -- line: 58
        -- upvalues: p2 (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy), getItemMeta (copy)
        local v3 = getItemMeta(p5.Name)

        if not v3.gadget or p5:GetAttribute("ClientPlaced") then
            return nil
        end

        local v4 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Configure",
            HoldDuration = 0,
            RequiresLineOfSight = false,
            MaxActivationDistance = 6,
            ObjectText = v3.displayName,
            Parent = p5,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        p2.promptMap[p5] = v4
        v4.Triggered:Connect(function(p6) -- line: 80
            -- upvalues: p5 (copy), p2 (copy), Players (copy)
            if p6 ~= Players.LocalPlayer then
                return nil
            end

            p2:openGadgetMenu(p5)
        end)
    end)
end

function self.toggleGadgetVisibility(p7, p8, p9) -- line: 88
    -- upvalues: CollectionService (copy)
    local n1 = 0

    if not p8 then
        n1 = 1
    end

    local function v5(p10, p11) -- line: 93
        -- upvalues: p7 (copy), n1 (ref)
        local v6 = p7.promptMap[p11]

        if v6 then
            v6.Enabled = p10
        end

        for v7, descendant in (p11:GetDescendants()) do
            local _ = v7 - 1

            if descendant:IsA("Decal") then
                descendant.Transparency = n1
            elseif descendant:IsA("BasePart") or descendant:IsA("MeshPart") then
                local v8 = n1

                descendant.Transparency = v8
            end
        end

        p11.Transparency = 1
    end

    if p9 then
        v5(p8, p9)
    else
        for v9, v10 in (CollectionService:GetTagged("CreativeGadget")) do
            local _ = v9 - 1

            v5(p8, v10)
        end
    end
end

function self.getSavedDataForGadget(p12, p13, p14) -- line: 125
    local v11 = p12.creativeGadgetData[p13]

    if v11 ~= nil then
        v11 = v11[p14]
    end

    return v11
end

function self.saveDataToGadget(p15, p16, p17, p18) -- line: 135
    -- upvalues: MapUtil (copy)
    local v12 = MapUtil.getOrCreate(p15.creativeGadgetData, p16, {})

    v12[p17] = p18
    p15.creativeGadgetData[p16] = v12
end

self.requestGadgetRemoval = RuntimeLib.async(function(_, p20) -- line: 144
    -- upvalues: Flamework (copy), default (copy)
    default.Client:Get("RequestRemoveGadget"):CallServerAsync({
        blockInstance = p20
    }):andThen(function(p21) -- line: 147
        -- upvalues: p20 (copy), Flamework (copy)
        if not p21 then
            return p21
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            message = "Removed gadget at " .. tostring(p20.Position) .. "."
        })

        return p21
    end)
end)
self.requestGadgetCreation = RuntimeLib.async(function(p22, p23) -- line: 156
    -- upvalues: getCreativeGadgetMeta (copy), getItemMeta (copy), ItemType (copy)
    local v16 = p22.creativeGadgetData[p23]

    if not v16 then
        return false
    end

    local Name = p23.Name

    for v17, _ in getCreativeGadgetMeta(Name).config do
        local _ = v16[v17]
    end

    local Team = v16.Team
    local v18 = tonumber(v16.Cooldown)
    local v20 = tonumber(v16["Max Stack Size"])
    local Item = v16.Item

    if Name == ItemType.BED_GADGET then
        if Team == "" or not Team then
            return false
        end

        return p22:setUpBed(p23, Team)
    end

    if Name == ItemType.TEAM_GENERATOR_GADGET then
        if Team ~= "" and Team and v18 ~= 0 and v18 == v18 and v18 and v20 ~= 0 and v20 == v20 and v20 then
            return p22:setUpTeamGenerator(p23, Team, v18, v20)
        end

        return false
    end

    if Name == ItemType.GLOBAL_GENERATOR_GADGET then
        if Item == ""
            or not Item
            or v18 == 0
            or v18 ~= v18
            or not v18
            or v20 == 0
            or v20 ~= v20
            or not v20 then
            return false
        end

        if getItemMeta(Item) then
            return p22:setUpGlobalGenerator(p23, Item, v18, v20)
        end

        return false
    end

    if Name ~= ItemType.SPAWN_GADGET then
        return true
    end

    if Team == "" or not Team then
        return false
    end

    return p22:setUpTeamSpawn(p23, Team)
end)
self.setUpBed = RuntimeLib.async(function(_, p25, p26) -- line: 211
    -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient (copy), default (copy)
    local v22 = KnitClient.Controllers.TeamController:getTeamById(p26)

    if not v22 then
        return false
    end

    return default.Client:Get("RequestCreateBed"):CallServerAsync({
        blockInstance = p25,
        teamId = p26
    }):andThen(function(p27) -- line: 219
        -- upvalues: p25 (copy), v22 (copy), Flamework (copy), ColorUtil (copy)
        if not p27 then
            return p27
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            message = "Placed a bed for <font color=\"" .. ColorUtil.richTextColor(v22.color) .. "\">" .. v22.name .. "</font> at " .. tostring(p25.Position) .. "."
        })

        return p27
    end)
end)
self.setUpGlobalGenerator = RuntimeLib.async(function(_, p29, p30, p31, p32) -- line: 228
    -- upvalues: Flamework (copy), default (copy)
    return default.Client:Get("RequestCreateGenerator"):CallServerAsync({
        blockInstance = p29,
        item = p30,
        cooldown = p31,
        maxStackSize = p32
    }):andThen(function(p33) -- line: 234
        -- upvalues: p29 (copy), p30 (copy), Flamework (copy)
        if not p33 then
            return p33
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            message = "Placed a global generator of " .. p30 .. " at " .. tostring(p29.Position) .. "."
        })

        return p33
    end)
end)
self.setUpTeamGenerator = RuntimeLib.async(function(_, p35, p36, p37, p38) -- line: 243
    -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient (copy), default (copy)
    local v28 = KnitClient.Controllers.TeamController:getTeamById(p36)

    if not v28 then
        return false
    end

    return default.Client:Get("RequestCreateTeamGenerator"):CallServerAsync({
        blockInstance = p35,
        teamId = p36,
        cooldown = p37,
        maxStackSize = p38
    }):andThen(function(p39) -- line: 253
        -- upvalues: p35 (copy), v28 (copy), Flamework (copy), ColorUtil (copy)
        if not p39 then
            return p39
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            message = "Placed a team generator for <font color=\"" .. ColorUtil.richTextColor(v28.color) .. "\">" .. v28.name .. "</font> at " .. tostring(p35.Position) .. "."
        })

        return p39
    end)
end)
self.setUpTeamSpawn = RuntimeLib.async(function(_, p41, p42) -- line: 262
    -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient (copy), default (copy)
    if p42 == "" or not p42 then
        return false
    end

    local v32 = KnitClient.Controllers.TeamController:getTeamById(p42)

    if not v32 then
        return false
    end

    return default.Client:Get("RequestSetTeamSpawn"):CallServerAsync({
        blockInstance = p41,
        teamId = p42
    }):andThen(function(p43) -- line: 273
        -- upvalues: p41 (copy), v32 (copy), Flamework (copy), ColorUtil (copy)
        if not p43 then
            return p43
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            message = "Changed the spawn position for <font color=\"" .. ColorUtil.richTextColor(v32.color) .. "\">" .. v32.name .. "</font> to " .. tostring(p41.Position) .. "."
        })

        return p43
    end)
end)

function self.openGadgetMenu(_, p45) -- line: 282
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CREATIVE_GADGET_MENU, {
        CreativeGadgetBlockInstance = p45
    })
end

function self.closeGadgetMenu(_) -- line: 287
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CREATIVE_GADGET_MENU)
end

KnitClient.CreateController(self.new())

return nil

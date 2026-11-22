-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local CollectorPlayer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "collector", "collector-player").CollectorPlayer
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PvPArenaAugmentIcon = RuntimeLib.import(script, script.Parent, "ui", "pvp-arena-augment-icon").PvPArenaAugmentIcon
local PvPArenaAugmentSelectionInterface = RuntimeLib.import(script, script.Parent, "ui", "pvp-arena-augment-selection-interface").PvPArenaAugmentSelectionInterface
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "PvpArenaAugmentSelectionController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.PVP_ARENA })
    p1.Name = "PvpArenaAugmentSelectionController"
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 44
    -- upvalues: Players (copy), ClientStore (copy), default (copy)
    p3.selectedAugments = {}
    default.Client:Get("PvPArenaStartAugmentSelection"):Connect(function(p4) -- line: 46
        -- upvalues: p3 (copy)
        p3.selectedAugment = nil
        p3:mountAugmentSelectionInterface(p4.augments, p4.endTime, p4.rerolls)
    end)
    default.Client:Get("PvPArenaAugmentForceSelect"):Connect(function(p5) -- line: 50
        -- upvalues: p3 (copy)
        p3:selectAugment(p5.augment)
    end)
    default.Client:Get("PvPArenaAugmentUserIdSelected"):Connect(function(p6) -- line: 53
        -- upvalues: p3 (copy), Players (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "BedwarsSetPvPArenaAugmentSelection",
            userId = p6.userId,
            augment = p6.augment
        })

        if p6.userId == Players.LocalPlayer.UserId then
            p3.selectedAugments[p6.augment] = true
        end
    end)
end

function self.selectAugment(p7, p8) -- line: 66
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), ClientSyncEvents (copy), default (copy), sounds (copy)
    if p7.selectedAugment then
        return nil
    end

    p7.selectedAugment = p8
    AudioManager:playAudio(sounds.gameplay.spirit_orbs.spiritorb_absorb_1, {
        category = AudioCategory.GAMEPLAY
    })
    default.Client:Get("PvPArenaAugmentSelected"):SendToServer({
        augment = p8
    })
    ClientSyncEvents.PvPArenaAugmentClientSelected:fire(p8)
    p7:setupAugmentInfoIcon(p8)
    task.delay(1, function() -- line: 79
        -- upvalues: Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("PvpArenaAugmentSelectionInterface")
    end)
end

function self.mountAugmentSelectionInterface(_, p10, p11, p12) -- line: 83
    -- upvalues: Flamework (copy), PvPArenaAugmentSelectionInterface (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("PvpArenaAugmentSelectionInterface") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("PvpArenaAugmentSelectionInterface")
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "PvpArenaAugmentSelectionInterface",
        app = PvPArenaAugmentSelectionInterface
    }, {
        SelectionEndTime = p11,
        Augments = p10,
        Rerolls = p12
    })
end

function self.setupAugmentInfoIcon(p13, p14) -- line: 96
    -- upvalues: KnitClient (copy), make (copy), src (copy), Workspace (copy), CollectorPlayer (copy), PvPArenaAugmentIcon (copy)
    p13.augmentInfoIcon = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(PvPArenaAugmentIcon, {
        EnableTooltip = true,
        Augment = p14,
        FrameProps = {
            Size = UDim2.fromScale(1, 1)
        }
    }), "Left", "AugmentInfoIcon", UDim2.fromScale(0.1, 1))

    local CurrentCamera = Workspace.CurrentCamera
    local v3 = KnitClient.Controllers.StatusInfoListController:getList()

    if CurrentCamera and v3 then
        local v4 = make("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.03, 0.03)
        })

        src.mount(src.createElement(PvPArenaAugmentIcon, {
            Augment = p14
        }), v4)

        local v5 = KnitClient.Controllers.StatusInfoListController:getList()

        if v5 ~= nil then
            v5 = v5:WaitForChild("AugmentInfoIcon", 5)
        end

        if v5 ~= nil then
            v5 = v5:FindFirstChildWhichIsA("GuiObject")
        end

        if not (if v5 == nil then v5 else v5:IsA("GuiObject")) then
            return
        end

        local v6 = Vector2.new(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2)
        local v7 = if v5 == nil then v5 else v5.AbsolutePosition.X

        CollectorPlayer:create(v4, v6, Vector2.new(v7, v5.AbsolutePosition.Y + v5.AbsoluteSize.Y / 2), {
            amount = 1,
            disableSounds = true
        }).play()
    end
end

function self.getLocalPlayerAugmentSelections(p15) -- line: 144
    return p15.selectedAugments
end

KnitClient.CreateController(self.new())

return nil

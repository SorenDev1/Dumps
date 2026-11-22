-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, WatchCollectionTag = out.DeviceUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "RoyaleBedController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.BATTLE_ROYALE })
    p1.Name = "RoyaleBedController"
    p1.bedSet = {}
    p1.ghostTeammate = {}
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 39
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), CollectionService (copy), Players (copy), default (copy)
    p3:initPrompt()
    WatchCollectionTag("royale-bed", function(p4) -- line: 41
        -- upvalues: p3 (copy), KnitClient (copy), CollectionService (copy), Players (copy)
        p3.bedSet[p4] = true

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetAttribute("GhostForm")
        end

        if Character ~= 0 and Character == Character and Character ~= "" and Character then
            return
        end

        local v4 = not KnitClient.Controllers.BattleRotaleGhostController:isLocalGhost()

        if v4 then
            local n1 = 0

            for _ in p3.ghostTeammate do
                n1 += 1
            end

            v4 = n1 > 0
        end

        if v4 then
            CollectionService:AddTag(p4, "revive-bed")
        end
    end)
    WatchCollectionTag("ghost-player", function(p5) -- line: 65
        -- upvalues: p3 (copy), Players (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p5:GetAttribute("PlayerID"))

        if not PlayerByUserId then
            return
        end

        if PlayerByUserId == Players.LocalPlayer or PlayerByUserId.Team ~= Players.LocalPlayer.Team then
            return nil
        end

        p3.ghostTeammate[PlayerByUserId] = true
        p3:enableAllPrompts()
    end)
    default.Client:Get("ReviveEffect"):Connect(function(p6) -- line: 75
        -- upvalues: p3 (copy)
        if p3.ghostTeammate[p6.player] == nil then
            return
        end

        p3.ghostTeammate[p6.player] = nil

        local n2 = 0

        for _ in p3.ghostTeammate do
            n2 += 1
        end

        if n2 == 0 then
            p3:disableAllPrompts()
        end
    end)
    default.Client:Get("BeconeGhost"):Connect(function(_) -- line: 93
        -- upvalues: p3 (copy)
        p3:disableAllPrompts()
    end)
end

function self.initPrompt(_) -- line: 97
    -- upvalues: DeviceUtil (copy), KnitClient (copy), InteractionCategory (copy), InteractionPriority (copy), default (copy)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Bed",
        interactionObjectText = "Revive Your Teammates!",
        interactionTag = "revive-bed",
        maxActivationDistance = 20,
        removePromptOnInteract = false,
        holdDuration = 8,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.OTHER,
        category = InteractionCategory.OTHER,
        KeyCode = Enum.KeyCode.R,
        onInteracted = function(_, p10, _) -- onInteracted | line: 109
            -- upvalues: default (copy)
            default.Client:Get("BedRevive"):SendToServer({
                bedPosition = p10.Position
            })
        end
    })
end

function self.enableAllPrompts(p12) -- line: 117
    -- upvalues: CollectionService (copy), Players (copy)
    local n3 = 0

    for _ in p12.ghostTeammate do
        n3 += 1
    end

    if n3 == 0 then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetAttribute("GhostForm")
    end

    if Character ~= 0 and Character == Character and Character ~= "" and Character then
        return nil
    end

    local bedSet = p12.bedSet

    local function v5(p13) -- line: 135
        -- upvalues: CollectionService (copy)
        CollectionService:AddTag(p13, "revive-bed")

        local v6 = p13:WaitForChild("Part", 3)

        if v6 ~= nil then
            v6 = v6:FindFirstChildOfClass("BillboardGui")
        end

        if v6 then
            v6.Enabled = true
        end
    end

    for v7 in bedSet do
        CollectionService:AddTag(v7, "revive-bed")

        local v8 = v7:WaitForChild("Part", 3)

        if v8 ~= nil then
            v8 = v8:FindFirstChildOfClass("BillboardGui")
        end

        if v8 then
            v8.Enabled = true
        end
    end
end

function self.disableAllPrompts(p14) -- line: 150
    -- upvalues: CollectionService (copy)
    local bedSet = p14.bedSet

    local function v9(p15) -- line: 152
        -- upvalues: CollectionService (copy)
        CollectionService:RemoveTag(p15, "revive-bed")

        local v10 = p15:WaitForChild("Part", 3)

        if v10 ~= nil then
            v10 = v10:FindFirstChildOfClass("BillboardGui")
        end

        if v10 then
            v10.Enabled = false
        end
    end

    for v11 in bedSet do
        CollectionService:RemoveTag(v11, "revive-bed")

        local v12 = v11:WaitForChild("Part", 3)

        if v12 ~= nil then
            v12 = v12:FindFirstChildOfClass("BillboardGui")
        end

        if v12 then
            v12.Enabled = false
        end
    end
end

KnitClient.CreateController(self.new())

return nil

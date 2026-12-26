-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local VoidTurretViewWrapper = RuntimeLib.import(script, script.Parent, "ui", "void-turret-view").VoidTurretViewWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "VoidTabletController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "VoidTabletController"
    p1.nextAllowActivation = -1
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: HandKnitController (copy), ClientStore (copy)
    HandKnitController.KnitStart(p2)
    ClientStore.changed:connect(function(p3, p4) -- line: 45
        -- upvalues: ClientStore (copy)
        local selectedTurret = p3.Game.selectedTurret
        local selectedTurret2 = p4.Game.selectedTurret

        if selectedTurret == nil and selectedTurret ~= selectedTurret2 then
            ClientStore:dispatch({
                type = "InventorySelectHotbarSlot",
                slot = 0
            })
        end
    end)
end

function self.attemptToActivate(p5) -- line: 57
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), CollectionService (copy), Players (copy), EntityDamageEventZap (copy), CreateRoduxApp (copy), AnimationType (copy), GameAnimationUtil (copy), TurretId (copy), EntityUtil (copy), VoidTurretViewWrapper (copy)
    if time() < p5.nextAllowActivation then
        return false
    end

    p5.nextAllowActivation = time() + 1

    if EntityUtil:getLocalPlayerEntity() == nil then
        warn("Could not find entity for localplayer")

        return false
    end

    local Tagged = CollectionService:GetTagged(TurretId.VOID_TURRET)

    local function v3(p6) -- line: 68
        -- upvalues: Players (copy)
        return p6:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId
    end

    local t4 = {}
    local n1 = 0

    for v4, v5 in Tagged do
        local _ = v4 - 1

        if v5:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId == true then
            n1 += 1
            t4[n1] = v5
        end
    end

    if #t4 == 0 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "You do not have any void turrets placed yet."
        })

        return false
    end

    local v6 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true,
        moveSpeedMultiplier = 0
    })

    p5.maid:GiveTask(function() -- line: 93
        -- upvalues: v6 (copy)
        v6.Destroy()
    end)

    local v7 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.USE_TABLET, {
        looped = true
    })

    p5.maid:GiveTask(function() -- line: 99
        -- upvalues: v7 (copy)
        if v7 ~= nil then
            v7:Stop()
        end
    end)

    local v8 = KnitClient.Controllers.ViewmodelController:addDisabler()

    p5.maid:GiveTask(function() -- line: 106
        -- upvalues: v8 (copy), KnitClient (copy)
        KnitClient.Controllers.ViewmodelController:removeDisabler(v8)
    end)
    p5:setupYield(function() -- line: 109
        -- upvalues: src2 (copy), CreateRoduxApp (copy), VoidTurretViewWrapper (copy)
        local v9 = CreateRoduxApp("VoidCameraView", VoidTurretViewWrapper)

        return function() -- line: 111
            -- upvalues: v9 (copy), src2 (copy)
            src2.unmount(v9)
        end
    end)

    local v10 = EntityDamageEventZap.On(function(p7, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 115
        -- upvalues: p5 (copy), Players (copy)
        if Players.LocalPlayer.Character and p7 == Players.LocalPlayer.Character then
            p5.maid:DoCleaning()
        end
    end)

    p5.maid:GiveTask(function() -- line: 120
        -- upvalues: v10 (copy)
        v10()
    end)

    return true
end

function self.onEnable(p21) -- line: 125
    -- upvalues: ClientStore (copy)
    if p21:attemptToActivate() == false then
        ClientStore:dispatch({
            type = "InventorySelectHotbarSlot",
            slot = 0
        })
    end
end

function self.isRelevantItem(_, p23) -- line: 134
    -- upvalues: ItemType (copy)
    return p23.itemType == ItemType.VOID_TURRET_TABLET
end

function self.onDisable(p24) -- line: 137
    p24.maid:DoCleaning()
end

return {
    VoidTabletController = KnitClient.CreateController(self.new())
}

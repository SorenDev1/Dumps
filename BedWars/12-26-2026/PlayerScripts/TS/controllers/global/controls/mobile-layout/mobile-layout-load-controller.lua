-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameCoreClientSyncEvents, getDefaultMobileLayoutDefinition = out.DeviceUtil, out.GameCoreClientSyncEvents, out.getDefaultMobileLayoutDefinition
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local t1 = {
    [Setting.MOBILE_AUTO_BRIDGE_BUTTON] = "AutoBridge",
    [Setting.MOBILE_BLOCK_BREAK_BUTTON] = "BlockBreak",
    [Setting.MOBILE_INTERACT_BUTTON] = "Interact",
    [Setting.MOBILE_PROJECTILE_BUTTON] = "FireProjectile"
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "MobileLayoutLoadController"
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
    -- upvalues: Signal (copy), Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MobileLayoutLoadController"
    p1.jumpButtonMaid = Maid.new()
    p1.jumpLayoutApplied = false
    p1.jumpLayoutUpdateQueued = false
    p1.hasLoadedMobileLayout = false
    p1.hasLoadedMobileLayoutSignal = Signal.new()
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: Flamework (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), getDefaultMobileLayoutDefinition (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), default (copy), t1 (copy)
    KnitController.KnitStart(p2)

    if not DeviceUtil.isMobileControls() then
        return nil
    end

    default.Client:Get("RetrieveCustomMobileLayout"):CallServerAsync():andThen(function(p3) -- line: 51
        -- upvalues: p2 (copy), Flamework (copy)
        if not (if p3 == nil then p3 else p3.mobileLayoutDefinition) then
            p2.hasLoadedMobileLayout = true
            p2.hasLoadedMobileLayoutSignal:Fire(true)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):setIsLegacyMode(false)

            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):setIsLegacyMode(false)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):registerMoblileLayoutDefinition(p3.mobileLayoutDefinition)
        p2.hasLoadedMobileLayout = true
        p2.hasLoadedMobileLayoutSignal:Fire(true)
    end)
    ClientSyncEvents.SettingChanged:connect(function(p4) -- line: 67
        -- upvalues: Flamework (copy), getDefaultMobileLayoutDefinition (copy), default (copy), t1 (copy)
        if t1[p4.setting] == nil then
            return nil
        end

        local v3 = t1[p4.setting]
        local mobileLayoutDefinition = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController").mobileLayoutDefinition

        if p4.value == true then
            mobileLayoutDefinition[v3] = getDefaultMobileLayoutDefinition()[v3]
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController").mobileLayoutDefinition[v3] = nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):registerMoblileLayoutDefinition(mobileLayoutDefinition)
        default.Client:Get("UpdateCustomMobileLayout"):SendToServer({
            mobileLayoutDefinition = mobileLayoutDefinition
        })
    end)

    local function v4(p5) -- line: 90
        -- upvalues: p2 (copy)
        if p5:IsA("PlayerGui") or p5.Name == "TouchGui" or p5.Name == "TouchControlFrame" or p5.Name == "JumpButton" then
            p2:queueJumpButtonLayout()
        end
    end

    Players.LocalPlayer.DescendantAdded:Connect(v4)
    Players.LocalPlayer.DescendantRemoving:Connect(v4)
    GameCoreClientSyncEvents.MobileLayoutRegistered:connect(function() -- line: 97
        -- upvalues: p2 (copy)
        p2:queueJumpButtonLayout()
    end)
    p2:queueJumpButtonLayout()
end

function self.onMobileLayoutLoaded(p6) -- line: 102
    -- upvalues: RuntimeLib (copy)
    if p6.hasLoadedMobileLayout then
        return RuntimeLib.Promise.new(function(p7) -- line: 105
            return p7(true)
        end)
    end

    return p6.hasLoadedMobileLayoutSignal:WaitPromise()
end

function self.queueJumpButtonLayout(p8) -- line: 111
    if p8.jumpLayoutUpdateQueued then
        return nil
    end

    p8.jumpLayoutUpdateQueued = true
    task.defer(function() -- line: 116
        -- upvalues: p8 (copy)
        p8.jumpLayoutUpdateQueued = false
        p8:loadJumpButtonLayout()
    end)
end

function self.loadJumpButtonLayout(p9) -- line: 121
    -- upvalues: Flamework (copy), Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui ~= nil then
        PlayerGui = PlayerGui:FindFirstChild("TouchGui")

        if PlayerGui ~= nil then
            PlayerGui = PlayerGui:FindFirstChild("TouchControlFrame")

            if PlayerGui ~= nil then
                PlayerGui = PlayerGui:FindFirstChild("JumpButton")
            end
        end
    end

    if not (if PlayerGui == nil then PlayerGui else PlayerGui:IsA("ImageButton")) then
        PlayerGui = nil
    end

    if PlayerGui ~= p9.jumpButton then
        p9.jumpButtonMaid:DoCleaning()
        p9.jumpButton = PlayerGui
        p9.jumpButtonDefaults = nil
        p9.jumpLayoutApplied = false

        if PlayerGui then
            for _, v5 in { "AnchorPoint", "Position", "Size", "SizeConstraint" } do
                p9.jumpButtonMaid:GiveTask(PlayerGui:GetPropertyChangedSignal(v5):Connect(function() -- line: 146
                    -- upvalues: p9 (copy)
                    return p9:queueJumpButtonLayout()
                end))
            end
        end
    end

    if not PlayerGui then
        return nil
    end

    local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController")
    local jumpButtonDefaults

    if v6:getIsLegacyMode() then
        if not (p9.jumpLayoutApplied and p9.jumpButtonDefaults) then
            return nil
        end

        jumpButtonDefaults = p9.jumpButtonDefaults
        p9.jumpLayoutApplied = false
    else
        local Jump = v6:getLayoutDimensions("Jump")

        if not (Jump.position and Jump.size) then
            return nil
        end

        if not p9.jumpLayoutApplied then
            p9.jumpButtonDefaults = {
                AnchorPoint = PlayerGui.AnchorPoint,
                Position = PlayerGui.Position,
                Size = PlayerGui.Size,
                SizeConstraint = PlayerGui.SizeConstraint
            }
        end

        p9.jumpLayoutApplied = true
        jumpButtonDefaults = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = Jump.position,
            Size = Jump.size,
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }
    end

    if PlayerGui.AnchorPoint ~= jumpButtonDefaults.AnchorPoint then
        PlayerGui.AnchorPoint = jumpButtonDefaults.AnchorPoint
    end

    if PlayerGui.SizeConstraint ~= jumpButtonDefaults.SizeConstraint then
        PlayerGui.SizeConstraint = jumpButtonDefaults.SizeConstraint
    end

    if PlayerGui.Size ~= jumpButtonDefaults.Size then
        PlayerGui.Size = jumpButtonDefaults.Size
    end

    if PlayerGui.Position ~= jumpButtonDefaults.Position then
        PlayerGui.Position = jumpButtonDefaults.Position
    end
end

KnitClient.CreateController(self.new())

return nil

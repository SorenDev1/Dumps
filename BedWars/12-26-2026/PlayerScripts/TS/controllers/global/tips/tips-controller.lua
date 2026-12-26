-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TipsUi = RuntimeLib.import(script, script.Parent, "ui", "tips-ui").TipsUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "TipsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TipsController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: KnitController (copy), ClientStore (copy), Setting (copy)
    KnitController.KnitStart(p2)
    ClientStore.changed:connect(function(p3, p4) -- line: 37
        -- upvalues: p2 (copy), ClientStore (copy), Setting (copy)
        if p3.Settings[Setting.SHOW_TIPS] ~= p4.Settings[Setting.SHOW_TIPS] and not ClientStore:getState().Settings[Setting.SHOW_TIPS] then
            p2:dismissTip()
        end
    end)
end

function self.showTip(p5, p6, p7) -- line: 45
    -- upvalues: RunService (copy), ClientStore (copy), Setting (copy)
    if not ClientStore:getState().Settings[Setting.SHOW_TIPS] then
        return false
    end

    if p5.currentTipTree then
        local connection

        connection = RunService.Heartbeat:Connect(function() -- line: 55
            -- upvalues: p5 (copy), p6 (copy), p7 (copy), connection (ref)
            if p5.currentTipTree then
                return
            end

            p5:mountTip(p6, p7)
            connection:Disconnect()
        end)
    else
        p5:mountTip(p6, p7)
    end

    return true
end

function self.mountTip(p8, p9, p10) -- line: 64
    -- upvalues: AudioManager (copy), default (copy), Maid (copy), src (copy), Players (copy), ClientStore (copy), Setting (copy), GameSound (copy), TipsUi (copy)
    if not ClientStore:getState().Settings[Setting.SHOW_TIPS] then
        return nil
    end

    local v3 = if p10 == nil then p10 else p10.duration

    if v3 == nil then
        v3 = 10
    end

    p8.tipMaid = Maid.new()

    local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if v4 then
        if if p10 == nil then p10 else p10.onMount then
            p10.onMount()
        end

        AudioManager:playAudio(GameSound.UI_OPEN)
        p8.currentTipTree = src.mount(src.createElement(TipsUi, {
            Text = p9,
            Lifetime = v3
        }), v4)
        p8.tipMaid:GiveTask(task.delay(v3, function() -- line: 95
            -- upvalues: p8 (copy)
            p8:dismissTip()
        end))

        if if p10 == nil then p10 else p10.onDismount then
            p8.tipMaid:GiveTask(p10.onDismount)
        end

        return
    end

    default.Warn("[TipsController] Timed out waiting for LocalPlayer.PlayerGui; skipping tip UI")

    return nil
end

function self.dismissTip(p11) -- line: 106
    -- upvalues: src (copy)
    if p11.currentTipTree then
        src.unmount(p11.currentTipTree)
        p11.currentTipTree = nil

        local tipMaid = p11.tipMaid

        if tipMaid ~= nil then
            tipMaid:DoCleaning()
        end
    end
end

KnitClient.CreateController(self.new())

return nil

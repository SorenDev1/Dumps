-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BarbarianKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "barbarian", "barbarian-kit").BarbarianKit
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local BarbarianRageBarWrapper = RuntimeLib.import(script, script.Parent, "ui", "barbarian-rage-bar").BarbarianRageBarWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "BarbarianKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BARBARIAN)
    p1.Name = "BarbarianKitController"
end

function self.onKitLocalActivated(p2, p3) -- line: 34
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), CreateRoduxApp (copy), ClientStore (copy), BarbarianKit (copy), GameSound (copy), BarbarianRageBarWrapper (copy)
    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("BarbarianRageLevel"):Connect(function() -- line: 35
        -- upvalues: Players (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "KitBarbarianSetRage",
            rage = Players.LocalPlayer:GetAttribute("BarbarianRageLevel")
        })
    end))

    local t4 = {
        type = "KitBarbarianSetRage"
    }
    local BarbarianRageLevel = Players.LocalPlayer:GetAttribute("BarbarianRageLevel")

    t4.rage = if BarbarianRageLevel == nil then 0 else BarbarianRageLevel
    ClientStore:dispatch(t4)

    local prev = if Players.LocalPlayer:GetAttribute("BarbarianRageLevel") == nil then nil else BarbarianKit.getSwordProgress(Players.LocalPlayer).prev
    local v3 = ClientStore.changed:connect(function(p4, p5) -- line: 53
        -- upvalues: prev (ref), AudioCategory (copy), AudioManager (copy), Players (copy), BarbarianKit (copy), GameSound (copy)
        local v4, v5

        if p4.Kit.barbarianRage ~= p5.Kit.barbarianRage then
            v4 = BarbarianKit.getSwordProgress(Players.LocalPlayer)

            if v4.prev ~= prev then
                v5 = prev ~= nil
                prev = v4.prev

                if v5 and p4.Kit.barbarianRage > p5.Kit.barbarianRage then
                    AudioManager:playAudio(GameSound.BEDWARS_PURCHASE_ITEM, {
                        category = AudioCategory.UI
                    })
                end
            end
        end
    end)

    p3:GiveTask(function() -- line: 67
        -- upvalues: v3 (copy)
        v3:disconnect()
    end)
    p2:unmountRageBar()
    p2.rageBarTree = CreateRoduxApp("BarbarianRageBar", BarbarianRageBarWrapper, {})
end

function self.onKitLocalDeactivated(p6) -- line: 73
    p6:unmountRageBar()
end

function self.onKitReplicationActivated(_, _) -- line: 76
end

function self.onKitReplicationDeactivated(_) -- line: 78
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 80
end

function self.onAbilityUsed(_, _, _) -- line: 82
end

function self.unmountRageBar(p16) -- line: 84
    -- upvalues: src (copy)
    if p16.rageBarTree then
        src.unmount(p16.rageBarTree)
        p16.rageBarTree = nil
    end
end

KnitClient.CreateController(self.new())

return nil

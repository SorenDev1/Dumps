-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "emote-handler").EmoteHandler
local RageBladeWinCount = RuntimeLib.import(script, script.Parent, "rage-blade-win-count").RageBladeWinCount
local v1
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "RageBladeEmoteController"
    end
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 27
end

function self.onStart(_) -- line: 29
    -- upvalues: KnitClient (copy), EmoteType (copy), v1 (ref)
    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local RAGE_BLADE = EmoteType.RAGE_BLADE

    EmoteHandlerController:registerHandler(RAGE_BLADE, v1)
end

Reflect.defineMetadata(self, "identifier", "client/controllers/global/locker/emote/handler/handlers/rage-blade/rage-blade-emote-controller@RageBladeEmoteController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })
v1 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "RageBladeEmoteHandler"
    end,
    __index = EmoteHandler
})
v1.__index = v1

function v1.new(...) -- line: 46
    -- upvalues: v1 (ref)
    local self = setmetatable({}, v1)

    return self:constructor(...) or self
end

function v1.constructor(p3, ...) -- line: 50
    -- upvalues: EmoteHandler (copy)
    EmoteHandler.constructor(p3, ...)
end

function v1.onEnable(p4, p5, p6, p7, p8) -- line: 53
    -- upvalues: KnitClient (copy), src (copy), Players (copy), ReplicatedStorage (copy), BedwarsKit (copy), EmoteType (copy), RageBladeWinCount (copy)
    if not p6.PrimaryPart or p7 ~= EmoteType.RAGE_BLADE then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Misc.RageBladeEmote:Clone()
    local v7 = (p6.Head.CFrame + Vector3.new(0, 3, 0)) * CFrame.Angles(0, 0, 1.3089969389957472)

    clone.Parent = p6
    clone:PivotTo(v7)
    p4:setupInstance(clone)

    local v8 = KnitClient.Controllers.KitContractController:getKitStats(BedwarsKit.BARBARIAN):expect()

    if v8 ~= nil then
        v8 = v8.wins
    end

    if v8 == nil then
        v8 = 0
    end

    local v9 = if p4:isPreview(p5) then Players.LocalPlayer else Players:GetPlayerByUserId(p5)
    local v10 = src.createElement(RageBladeWinCount, {
        Adornee = clone,
        WinCount = v8
    })

    if v9 ~= nil then
        v9 = v9:WaitForChild("PlayerGui", 5)
    end

    local RageBladeWinCount2 = src.mount(v10, v9, "RageBladeWinCount")

    p8:GiveTask(function() -- line: 87
        -- upvalues: clone (copy), RageBladeWinCount2 (copy), src (copy)
        src.unmount(RageBladeWinCount2)
        clone:Destroy()
    end)
end

function v1.onDisable(_, _, _, _) -- line: 92
end

return {
    default = self
}

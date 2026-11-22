-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "DetonatedBombController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DetonatedBombController"
    p1.bombMap = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("BombStickEvent"):Connect(function(p3) -- line: 32
        -- upvalues: p2 (copy)
        if not p3.hitPart then
            return nil
        end

        p2:attachBomb(p3.hitPart, p3.cFrame, p3.hitEntity, p3.bombOwner)
    end)
    default2.Client:Get("BombExplosion"):Connect(function(p4) -- line: 38
        -- upvalues: p2 (copy)
        p2:bombExplosion(p4.player)
    end)
end

function self.registerBomb(p5, p6, p7) -- line: 42
    local v3 = p5.bombMap[p6]

    if not v3 then
        p5.bombMap[p6] = { p7 }

        return
    end

    local bombMap = p5.bombMap
    local t4 = {}
    local v4 = #t4
    local v5 = #v3

    table.move(v3, 1, v5, v4 + 1, t4)
    t4[v4 + v5 + 1] = p7
    bombMap[p6] = t4
end

function self.bombExplosion(p8, p9) -- line: 63
    local v6 = p8.bombMap[p9]

    if not v6 then
        return nil
    end

    for _, v7 in v6 do
        v7:Destroy()
    end

    local t5 = {}

    p8.bombMap[p9] = t5
end

function self.attachBomb(p10, p11, p12, p13, p14) -- line: 79
    -- upvalues: default (copy), Players (copy), ReplicatedStorage (copy), WeldUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.DetonatedBomb:Clone()

    if not clone.PrimaryPart then
        return nil
    end

    local v8 = clone.PrimaryPart:WaitForChild("Indicator", 3)

    if not v8 then
        default.Warn("DetonatedBombController: \"Indicator\" did not appear under " .. clone.PrimaryPart:GetFullName())
    end

    if not v8 or p14 ~= Players.LocalPlayer then
        if v8 and p14.Team == Players.LocalPlayer.Team then
            v8.Color = Color3.fromRGB(217, 252, 23)
        end
    else
        v8.Color = Color3.fromRGB(26, 255, 5)
    end

    clone.Parent = p11
    clone:PivotTo(if p13 then p12:Lerp(CFrame.new(p11.Position), 0.5) else p12 * CFrame.Angles(0, 1.5707963267948966, 0))
    WeldUtil:weldParts(p11, clone.PrimaryPart)
    p10:registerBomb(p14, clone)
end

KnitClient.CreateController(self.new())

return nil

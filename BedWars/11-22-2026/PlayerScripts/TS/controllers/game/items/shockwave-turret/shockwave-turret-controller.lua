-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ShockwaveTurretController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ShockwaveTurretController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("shockWaveRelease"):Connect(function(p3) -- line: 28
        -- upvalues: p2 (copy)
        p2:playEffect(p3.turret)
        p2:clear(p3.turret)
        p2:chargeUp(p3.turret)
    end)
end

function self.playEffect(_, p5) -- line: 34
    local v3 = p5:WaitForChild("ShockWave", 3)

    if not v3 then
        return
    end

    local Descendants = v3:GetDescendants()

    local function v4(p6) -- line: 38
        if p6:IsA("ParticleEmitter") then
            p6:Emit(1)
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("ParticleEmitter") then
            v6:Emit(1)
        end
    end
end

self.chargeUp = RuntimeLib.async(function(_, p8) -- line: 48
    -- upvalues: default (copy), ItemType (copy)
    if p8.Name ~= ItemType.SHOCK_WAVE_TURRET then
        return
    end

    local v8 = p8:WaitForChild("Circle", 3)

    if v8 == nil then
        return nil
    end

    local n1 = 0
    local v9 = false

    while true do
        if v9 then
            n1 += 1
        else
            v9 = true
        end

        if not (n1 < 5) then
            break
        end

        task.wait(0.9)

        local v10 = "Circle" .. tostring(n1)
        local v11 = v8:WaitForChild(v10, 3)

        if v11 then
            v11.Color = Color3.fromRGB(0, 255, 0)
        else
            default.Warn("ShockwaveTurretController: \"" .. v10 .. "\" did not appear under " .. v8:GetFullName())
        end
    end
end)

function self.clear(_, p10) -- line: 78
    -- upvalues: ItemType (copy)
    if p10.Name ~= ItemType.SHOCK_WAVE_TURRET then
        return
    end

    local v12 = p10:WaitForChild("Circle", 3)

    if v12 ~= nil then
        v12 = v12:GetChildren()
    end

    if v12 == nil then
        return nil
    end

    for _, v13 in v12 do
        v13.Color = Color3.fromRGB(77, 77, 77)
    end
end

KnitClient.CreateController(self.new())

return nil

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "KillEffect"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 19
    p1.killerPlayer = p2
    p1.playDefaultKillEffect = true
end

function self.onKill(_, _, _, _) -- line: 23
    -- upvalues: Maid (copy)
    return Maid.new()
end

function self.isLocalKiller(p7) -- line: 26
    -- upvalues: Players (copy)
    return Players.LocalPlayer == p7.killerPlayer
end

function self.setPlayDefaultKillEffect(p8, p9) -- line: 29
    p8.playDefaultKillEffect = p9
end

function self.isPlayDefaultKillEffect(p10) -- line: 32
    return p10.playDefaultKillEffect
end

function self.hideCharacter(_, p12) -- line: 35
    local Descendants = p12:GetDescendants()

    local function v3(p13) -- line: 37
        if p13:IsA("BasePart") or p13:IsA("Decal") then
            p13.Transparency = 1
        elseif p13:IsA("BillboardGui") then
            p13:Destroy()
        elseif p13:IsA("ParticleEmitter") then
            p13.Transparency = NumberSequence.new(1)
        end
    end

    for v4, v5 in Descendants do
        v3(v5, v4 - 1, Descendants)
    end
end

function self.anchorCharacter(_, p15) -- line: 52
    local Descendants = p15:GetDescendants()

    local function v6(p16) -- line: 54
        if p16:IsA("BasePart") then
            p16.Anchored = true
        end
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v8:IsA("BasePart") then
            v8.Anchored = true
        end
    end
end

function self.scaleModel(_, p18, p19, p20) -- line: 63
    -- upvalues: TweenService (copy)
    local PrimaryPart = p18.PrimaryPart
    local v9

    for _, descendant in p18:GetDescendants() do
        if descendant:IsA("BasePart") then
            local t4 = {
                CFrame = PrimaryPart.CFrame:Lerp(descendant.CFrame, p19)
            }

            t4.Size = descendant.Size * p19
            v9 = TweenService:Create(descendant, p20, t4)
            v9:Play()
        end
    end

    return v9
end

return {
    KillEffect = self
}

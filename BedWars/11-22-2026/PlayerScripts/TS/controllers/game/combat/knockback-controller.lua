-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ExpireList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ExpireList
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local KnockbackUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "knockback-util").KnockbackUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "KnockbackController"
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
    -- upvalues: ExpireList (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KnockbackController"
    p1.lastKnockbackTime = 0
    p1.recentlyReceivedKnockback = ExpireList.new(0.3)
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: Players (copy), Workspace (copy), EntityDamageEventZap (copy), DamageType (copy), KnockbackUtil (copy), default (copy)
    EntityDamageEventZap.On(function(p3, _, p5, p6, p7, p8, p9, _, _, _, _, _, _, _) -- line: 38
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), DamageType (copy), KnockbackUtil (copy), default (copy)
        local PrimaryPart, v3, v4

        if p5 == DamageType.FALL then
            v4 = true
        elseif p3 == Players.LocalPlayer.Character then
            PrimaryPart = p3.PrimaryPart

            if PrimaryPart then
                if p6 then
                    v3 = Vector3.new(p6.X, p6.Y, p6.Z)
                end

                v4 = false
            else
                v4 = true
            end
        else
            v4 = true
        end

        if v4 then
            return
        end

        if v3 == nil and p7 and p7.PrimaryPart then
            v3 = p7.PrimaryPart.Position
        end

        if if p8 == nil then p8 else p8.disabled then
            return
        end

        local PrimaryPart2 = Players.LocalPlayer.Character.PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2 = PrimaryPart2.AssemblyMass
        end

        local v5, v6

        if PrimaryPart2 == 0 then
            v6 = false
        elseif PrimaryPart2 == PrimaryPart2 and PrimaryPart2 then
            v5 = PrimaryPart2
            v6 = true
        else
            v6 = false
        end

        if not v6 then
            v5 = 0
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p7)

        if PlayerFromCharacter then
            local v7 = p2.recentlyReceivedKnockback:getValues()

            if #v7 > 0 and v7[1] ~= PlayerFromCharacter.UserId then
                return nil
            end
        end

        if Workspace:GetServerTimeNow() - p2.lastKnockbackTime <= 0.05 then
            return nil
        end

        p2.lastKnockbackTime = Workspace:GetServerTimeNow()

        if PlayerFromCharacter then
            p2.recentlyReceivedKnockback:add(PlayerFromCharacter.UserId)
        end

        if p9 ~= nil then
            default.Client:Get("AckKnockback"):SendToServer({
                knockbackId = p9,
                playerPosition = PrimaryPart.Position
            })
        end

        KnockbackUtil.applyKnockback(PrimaryPart, v5, v3, p8)
    end)
end

function self.getLastKnockbackTime(p17) -- line: 95
    return p17.lastKnockbackTime
end

return {
    KnockbackController = KnitClient.CreateController(self.new())
}

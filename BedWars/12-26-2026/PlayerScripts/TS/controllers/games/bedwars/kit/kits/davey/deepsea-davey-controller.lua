-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, WatchCharacter = out.AnimationUtil, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "DeepseaDaveyController"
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
    BaseKitController.constructor(p1, BedwarsKit.DAVEY)
    p1.Name = "DeepseaDaveyController"
    p1.combatSet = {}
end

function self.onKitLocalActivated(_, _) -- line: 35
end

function self.onKitLocalDeactivated(_) -- line: 37
end

function self.onKitReplicationActivated(p5, p6) -- line: 39
    -- upvalues: WatchCharacter (copy), KnitClient (copy), EntityUtil (copy), BedwarsKitSkin (copy)
    p6:GiveTask(WatchCharacter(function(p7, p8, p9) -- line: 40
        -- upvalues: p5 (copy), KnitClient (copy), EntityUtil (copy), BedwarsKitSkin (copy)
        if KnitClient.Controllers.KitSkinController:getKitSkin(p8) ~= BedwarsKitSkin.DAVEY_DEEPSEA or not EntityUtil:getEntity(p7) then
            return nil
        end

        p9:GiveTask((p5:setUpCombatListener(p7)))
    end))
    p6:GiveTask(WatchCharacter(function(p10, p11) -- line: 52
        -- upvalues: p5 (copy), KnitClient (copy), BedwarsKitSkin (copy)
        if KnitClient.Controllers.KitSkinController:getKitSkin(p11) ~= BedwarsKitSkin.DAVEY_DEEPSEA then
            return nil
        end

        local v3 = p5:getFishModel(p11)
        local v4 = p11:WaitForChild("pufferfish", 1)

        if v4 ~= nil then
            v4 = v4:WaitForChild("Handle", 1)
        end

        if v4 then
            v4.Transparency = 1
        end

        if v3 then
            p5:setUpTrack(p10, v3)
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 71
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 73
end

function self.onAbilityUsed(_, _, _) -- line: 75
end

function self.setUpCombatListener(p19, p20) -- line: 77
    -- upvalues: AnimationUtil (copy), KnitClient2 (copy), Maid (copy), Workspace (copy), EntityUtil (copy), MatchState (copy)
    local v5 = Maid.new()

    v5:GiveTask((task.spawn(function() -- line: 79
        -- upvalues: p19 (copy), p20 (copy), AnimationUtil (copy), KnitClient2 (copy), Workspace (copy), EntityUtil (copy), MatchState (copy)
        while true do
            local v6 = task.wait(1)

            if v6 == 0 or v6 ~= v6 or not v6 then
                break
            end

            if KnitClient2.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
                local v7 = EntityUtil:getEntity(p20)

                if v7 and not v7:isDead() then
                    if p19.combatSet[v7] ~= nil then
                        if v7:getLastSwordHitTime() + 3 < Workspace:GetServerTimeNow() then
                            p19.combatSet[v7] = nil

                            local v9 = p19:getFishModel(v7:getInstance())

                            if v9 then
                                AnimationUtil:playAnimation(v9, "rbxassetid://18241231624")
                            end
                        end
                    elseif v7:getLastSwordHitTime() + 1 > Workspace:GetServerTimeNow() then
                        p19.combatSet[v7] = true

                        local v8 = p19:getFishModel(v7:getInstance())

                        if v8 then
                            AnimationUtil:playAnimation(v8, "rbxassetid://18241229092")
                        end
                    end
                end
            end
        end
    end)))

    return v5
end

function self.setUpTrack(_, _, p23) -- line: 117
    -- upvalues: AnimationUtil (copy)
    AnimationUtil:playAnimation(p23, "rbxassetid://18241231624")
end

function self.getFishModel(_, p25) -- line: 120
    local v10 = p25:WaitForChild("pufferfish", 1)

    if v10 ~= nil then
        v10 = v10:WaitForChild("Handle", 1)

        if v10 ~= nil then
            v10 = v10:WaitForChild("rig", 1)
        end
    end

    return v10
end

KnitClient.CreateController(self.new())

return nil

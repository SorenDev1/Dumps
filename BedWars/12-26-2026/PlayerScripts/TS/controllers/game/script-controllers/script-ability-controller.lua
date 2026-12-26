-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameCoreSharedConfig, getAbilityMeta = out.GameCoreSharedConfig, out.getAbilityMeta
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "ScriptAbilityController"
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
    p1.Name = "ScriptAbilityController"
    p1.abilityMaidMap = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Flamework (copy), getAbilityMeta (copy), Maid (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("ScriptBulkUpdateAbility", function(p3) -- line: 32
        -- upvalues: p2 (copy)
        for v3, v4 in p3.abilityDtos do
            local _ = v3 - 1

            p2:convertDtoToAbilityMeta(v4)
        end
    end)
    default.Client:OnEvent("ScriptCreateAbility", function(p4) -- line: 41
        -- upvalues: p2 (copy)
        p2:convertDtoToAbilityMeta(p4.abilityDto)
    end)
    default.Client:OnEvent("ScriptEnableAbility", function(p5) -- line: 44
        -- upvalues: p2 (copy), Flamework (copy), getAbilityMeta (copy), Maid (copy)
        if not getAbilityMeta(p5.abilityName) then
            return nil
        end

        local v5 = Maid.new()

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(p5.abilityName, {
            abilityType = p5.abilityType or "KitPrimary",
            abilityButton = {
                icon = p5.iconImage
            }
        }):andThen(function(p6) -- line: 55
            -- upvalues: v5 (copy)
            v5:GiveTask(p6)
        end)
        p2.abilityMaidMap[p5.abilityName] = v5
    end)
    default.Client:OnEvent("ScriptRemoveAbility", function(p7) -- line: 63
        -- upvalues: p2 (copy)
        local v6 = p2.abilityMaidMap[p7.abilityName]

        if v6 ~= nil then
            v6:DoCleaning()
        end
    end)
end

function self.convertDtoToAbilityMeta(_, p9) -- line: 72
    -- upvalues: GameCoreSharedConfig (copy)
    GameCoreSharedConfig.AbilityMetatable[p9.name] = {
        actionBarName = p9.name,
        usableProgress = {
            displayProgressOnButton = true,
            progressNeededPerUse = p9.progressNeededPerUse,
            stacks = p9.maxProgress / p9.progressNeededPerUse,
            initialProgress = p9.maxProgress
        }
    }
end

KnitClient.CreateController(self.new())

return nil

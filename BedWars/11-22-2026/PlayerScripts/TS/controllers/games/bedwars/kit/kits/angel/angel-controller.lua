-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local BuildRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").BuildRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local AngelKitApp = RuntimeLib.import(script, script.Parent, "ui", "angel-ui").AngelKitApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "AngelController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.ANGEL)
    p1.Name = "AngelController"
    p1.maid = Maid.new()
    p1.didFirstLevelUp = false
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 37
    -- upvalues: Flamework (copy), BuildRoduxApp (copy), AngelKitApp (copy)
    p4:GiveTask(task.defer(function() -- line: 38
        -- upvalues: p3 (copy), Flamework (copy), BuildRoduxApp (copy), AngelKitApp (copy)
        local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(BuildRoduxApp(AngelKitApp, {
            undefined = nil
        }))

        p3.maid:GiveTask(v3)
    end))
end

function self.onKitLocalDeactivated(_) -- line: 45
end

function self.onKitReplicationActivated(p6, p7) -- line: 47
    -- upvalues: Flamework (copy), ClientStore (copy), AbilityId (copy), AbilityMeta (copy), default (copy)
    default.Client:OnEvent("AngelProgress", function(p8) -- line: 48
        -- upvalues: p6 (copy), Flamework (copy), ClientStore (copy), AbilityId (copy), AbilityMeta (copy)
        ClientStore:dispatch({
            type = "KitAngelIncrementProgress",
            progress = p8.newProgress
        })

        if p8.levelUp and not p6.didFirstLevelUp then
            p6.didFirstLevelUp = true
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.TRINITY_SWAP_FORM, AbilityMeta[AbilityId.TRINITY_SWAP_FORM].triggerConfig):andThen(function(p9) -- line: 57
                -- upvalues: p6 (copy)
                p6.maid:GiveTask(p9)
            end)
        end
    end):andThen(function(p10) -- line: 63
        -- upvalues: p7 (copy)
        p7:GiveTask(p10)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 68
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 70
end

function self.onAbilityUsed(_, _, _) -- line: 72
end

function self.onKitDisabled(p18) -- line: 74
    p18.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil

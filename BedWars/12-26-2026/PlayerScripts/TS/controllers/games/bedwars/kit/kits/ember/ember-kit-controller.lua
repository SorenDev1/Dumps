-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService, Workspace = services.CollectionService, services.ReplicatedStorage, services.RunService, services.Workspace
local BuildRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").BuildRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local EmberProgressBar = RuntimeLib.import(script, script.Parent, "emberUI", "ember-progress-bar").EmberProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "EmberKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.EMBER)
    p1.Name = "EmberKitController"
    p1.upgradeRequirement = 10
    p1.maid = Maid.new()
end

function self.onKitLocalActivated(_, p3) -- line: 39
    -- upvalues: Flamework (copy), BuildRoduxApp (copy), EmberProgressBar (copy)
    p3:GiveTask((Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(BuildRoduxApp(EmberProgressBar))))
end

function self.onKitLocalDeactivated(_) -- line: 43
end

function self.onKitReplicationActivated(p5, p6) -- line: 45
    -- upvalues: ClientStore (copy), default (copy)
    default.Client:OnEvent("EmberProgress", function(p7) -- line: 46
        -- upvalues: p5 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "KitEmberIncrementProgress",
            progress = p7.incrementProgress / p5.upgradeRequirement
        })
    end):andThen(function(p8) -- line: 51
        -- upvalues: p6 (copy)
        p6:GiveTask(p8)
    end)
    default.Client:OnEvent("PlayEmberEffect", function(p9) -- line: 54
        -- upvalues: p5 (copy)
        p5:createEffect(p9.player)
    end):andThen(function(p10) -- line: 56
        -- upvalues: p6 (copy)
        p6:GiveTask(p10)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 60
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 62
end

function self.onAbilityUsed(_, _, _) -- line: 64
end

function self.createEffect(p18, p19) -- line: 66
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy)
    local v3 = EntityUtil:getEntity(p19)

    if not v3 then
        return nil
    end

    p18:playAscendEffect(v3)

    local clone = ReplicatedStorage.Assets.Effects.EmberUpgrade:Clone()
    local t4 = {
        clone
    }
    local v4 = #t4
    local Descendants = clone:GetDescendants()

    table.move(Descendants, 1, #Descendants, v4 + 1, t4)

    local function v5(p20) -- line: 78
        -- upvalues: GameQueryUtil (copy)
        GameQueryUtil:setQueryIgnored(p20, true)
    end

    for v6, v7 in t4 do
        local _ = v6 - 1

        GameQueryUtil:setQueryIgnored(v7, true)
    end

    local Descendants2 = clone:GetDescendants()

    local function v8(p21) -- line: 85
        if p21:IsA("Part") then
            p21:SetAttribute("InitialTransparency", 1)
        end
    end

    for v9, v10 in Descendants2 do
        local _ = v9 - 1

        if v10:IsA("Part") then
            v10:SetAttribute("InitialTransparency", 1)
        end
    end

    CollectionService:AddTag(clone, "FirstPersonHidden")
    clone:PivotTo(v3:getInstance():GetPrimaryPartCFrame())
    clone.Parent = Workspace
    RunService.Heartbeat:Connect(function() -- line: 96
        -- upvalues: v3 (copy), clone (copy)
        if not v3:isAlive() or v3:getInstance().PrimaryPart == nil then
            clone:Destroy()

            return nil
        end

        clone:PivotTo(v3:getInstance():GetPrimaryPartCFrame())
    end)
end

function self.playAscendEffect(_, p23) -- line: 104
    -- upvalues: CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.EmberAscend:Clone()

    CollectionService:AddTag(clone, "FirstPersonHidden")
    clone:PivotTo(p23:getInstance():GetPrimaryPartCFrame())
    clone.Parent = Workspace

    local v11 = tick() + 1

    RunService.Heartbeat:Connect(function() -- line: 111
        -- upvalues: p23 (copy), clone (copy), v11 (copy)
        if tick() > v11 then
            clone:Destroy()
        end

        if tick() < v11 then
            clone:PivotTo(p23:getInstance():GetPrimaryPartCFrame())
        end
    end)
end

KnitClient.CreateController(self.new())

return nil

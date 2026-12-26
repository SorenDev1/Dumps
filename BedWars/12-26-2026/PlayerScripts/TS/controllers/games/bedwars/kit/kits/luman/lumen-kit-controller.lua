-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local BuildRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").BuildRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local LumenBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "lumen", "lumen-balance").LumenBalance
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local LumenProgressBar = RuntimeLib.import(script, script.Parent, "ui", "lumen-progress-bar").LumenProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "LumenKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.LUMEN)
    p1.Name = "LumenKitController"
end

function self.onKitLocalActivated(_, p3) -- line: 38
    -- upvalues: Flamework (copy), Players (copy), BuildRoduxApp (copy), ClientStore (copy), LumenBalance (copy), LumenProgressBar (copy)
    local function v3() -- line: 39
        -- upvalues: Players (copy), ClientStore (copy), LumenBalance (copy)
        local LumenProgress = Players.LocalPlayer:GetAttribute("LumenProgress")

        if LumenProgress == nil then
            LumenProgress = 0
        end

        ClientStore:dispatch({
            type = "KitLumenSetProgress",
            progress = LumenProgress / LumenBalance.UPGRADE_REQ
        })
    end

    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("LumenProgress"):Connect(v3))

    local LumenProgress = Players.LocalPlayer:GetAttribute("LumenProgress")

    if LumenProgress == nil then
        LumenProgress = 0
    end

    ClientStore:dispatch({
        type = "KitLumenSetProgress",
        progress = LumenProgress / LumenBalance.UPGRADE_REQ
    })
    p3:GiveTask((Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(BuildRoduxApp(LumenProgressBar))))
end

function self.onKitLocalDeactivated(_) -- line: 55
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "KitLumenSetProgress",
        progress = 0
    })
end

function self.onKitReplicationActivated(p5, p6) -- line: 61
    -- upvalues: default (copy)
    default.Client:OnEvent("PlayLumenEffect", function(p7) -- line: 62
        -- upvalues: p5 (copy)
        p5:createEffect(p7)
    end):andThen(function(p8) -- line: 64
        -- upvalues: p6 (copy)
        p6:GiveTask(p8)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 68
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 70
end

function self.onAbilityUsed(_, _, _) -- line: 72
end

function self.createEffect(p16, p17) -- line: 74
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy)
    local v4 = EntityUtil:getEntity(p17)

    if not v4 then
        return nil
    end

    p16:playAscendEffect(v4)

    local clone = ReplicatedStorage.Assets.Effects.LumenUpgrade:Clone()
    local t4 = {
        clone
    }
    local v5 = #t4
    local Descendants = clone:GetDescendants()

    table.move(Descendants, 1, #Descendants, v5 + 1, t4)

    local function v6(p18) -- line: 86
        -- upvalues: GameQueryUtil (copy)
        GameQueryUtil:setQueryIgnored(p18, true)
    end

    for v7, v8 in t4 do
        local _ = v7 - 1

        GameQueryUtil:setQueryIgnored(v8, true)
    end

    local Descendants2 = clone:GetDescendants()

    local function v9(p19) -- line: 93
        if p19:IsA("Part") then
            p19:SetAttribute("InitialTransparency", 1)
        end
    end

    for v10, v11 in Descendants2 do
        local _ = v10 - 1

        if v11:IsA("Part") then
            v11:SetAttribute("InitialTransparency", 1)
        end
    end

    CollectionService:AddTag(clone, "FirstPersonHidden")
    clone:PivotTo(v4:getInstance():GetPrimaryPartCFrame())
    clone.Parent = Workspace
    RunService.Heartbeat:Connect(function() -- line: 104
        -- upvalues: v4 (copy), clone (copy)
        if not v4:isAlive() or v4:getInstance().PrimaryPart == nil then
            return nil
        end

        clone:PivotTo(v4:getInstance():GetPivot())
    end)
end

function self.playAscendEffect(_, p21) -- line: 111
    -- upvalues: CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.LumenAscend:Clone()

    CollectionService:AddTag(clone, "FirstPersonHidden")
    clone:PivotTo(p21:getInstance():GetPrimaryPartCFrame())
    clone.Parent = Workspace

    local v13 = tick() + 1
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 119
        -- upvalues: p21 (copy), clone (copy), v13 (copy), connection (ref)
        if tick() > v13 then
            clone:Destroy()
            connection:Disconnect()
        end

        if tick() < v13 then
            clone:PivotTo(p21:getInstance():GetPivot())
        end
    end)
end

KnitClient.CreateController(self.new())

return nil

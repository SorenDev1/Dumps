-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local TeamController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "team", "team-controller").TeamController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local ZenithShopTaxProgressBar = RuntimeLib.import(script, script.Parent, "ui", "zenith-shop-tax-progress-bar").ZenithShopTaxProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "DisruptionController"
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
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.DISRUPTOR)
    p1.Name = "DisruptionController"
    p1.lastOpen = 0
    p1.highlightMap = {}
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 42
    -- upvalues: Flamework (copy), src (copy), Players (copy), ClientSyncEvents (copy), TeamController (copy), MatchState (copy), ZenithShopTaxProgressBar (copy)
    p4:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(ZenithShopTaxProgressBar)))
    p4:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 44
        -- upvalues: p3 (copy), Players (copy), TeamController (copy), MatchState (copy)
        if p5.matchState ~= MatchState.RUNNING then
            return
        end

        local v3 = TeamController:getPlayerTeam(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.name
        end

        local Players2 = Players:GetPlayers()

        local function v4(p6) -- line: 52
            -- upvalues: v3 (ref), p3 (copy)
            p6:GetAttributeChangedSignal("DisruptorActivation"):Connect(function() -- line: 53
                -- upvalues: p6 (copy), v3 (ref), p3 (copy)
                local DisruptorActivation = p6:GetAttribute("DisruptorActivation")

                if DisruptorActivation ~= 0 and DisruptorActivation == DisruptorActivation and DisruptorActivation ~= "" and DisruptorActivation and p6:GetAttribute("DisruptorTarget") == v3 then
                    p3:createHighLight(p6)
                else
                    p3:removeHighLight(p6)
                end
            end)
            p6:GetAttributeChangedSignal("DisruptorTarget"):Connect(function() -- line: 65
                -- upvalues: p6 (copy), v3 (ref), p3 (copy)
                if p6:GetAttribute("DisruptorTarget") == v3 then
                    local DisruptorActivation = p6:GetAttribute("DisruptorActivation")

                    if DisruptorActivation ~= 0 and DisruptorActivation == DisruptorActivation and DisruptorActivation ~= "" and DisruptorActivation then
                        p3:createHighLight(p6)
                    end
                else
                    p3:removeHighLight(p6)
                end
            end)
        end

        for v5, player in Players2 do
            v4(player, v5 - 1, Players2)
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 82
end

function self.onKitReplicationActivated(p8, p9) -- line: 84
    -- upvalues: Flamework (copy), AudioManager (copy), Players (copy), BedwarsAppIds (copy), default (copy), GameSound (copy)
    local v6 = default.Client:OnEvent("DisruptionCollect", function(_) -- line: 86
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP)
    end)

    p9:GiveTask(function() -- line: 89
        -- upvalues: v6 (copy)
        v6:cancel()
    end)

    local connection = Players.LocalPlayer:GetAttributeChangedSignal("DisruptionPriceIncrease"):Connect(function() -- line: 93
        -- upvalues: p8 (copy), Flamework (copy), BedwarsAppIds (copy)
        local v7 = time()
        local v8 = v7 - p8.lastOpen >= 2.5
        local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.BEDWARS_ITEM_SHOP)

        if not (v8 and v9) then
            return
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.BEDWARS_ITEM_SHOP)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BEDWARS_ITEM_SHOP, {})
        p8.lastOpen = v7
    end)

    p9:GiveTask(function() -- line: 103
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 107
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 109
end

function self.onAbilityUsed(_, _, _) -- line: 111
end

function self.createHighLight(p18, p19) -- line: 113
    -- upvalues: make (copy)
    local v10 = make("Highlight", {
        FillTransparency = 1,
        OutlineTransparency = 0,
        Parent = p19.Character,
        OutlineColor = Color3.fromRGB(255, 120, 120),
        FillColor = Color3.fromRGB(255, 150, 150),
        DepthMode = Enum.HighlightDepthMode.Occluded
    })

    p18.highlightMap[p19] = v10
end

function self.removeHighLight(p20, p21) -- line: 127
    local v11 = p20.highlightMap[p21]

    if v11 ~= nil then
        v11:Destroy()
    end

    p20.highlightMap[p21] = nil
end

KnitClient.CreateController(self.new())

return nil

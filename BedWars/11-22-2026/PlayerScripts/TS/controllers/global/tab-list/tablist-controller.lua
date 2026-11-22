-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, StarterGui, UserInputService = services.ContextActionService, services.StarterGui, services.UserInputService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local TabList = RuntimeLib.import(script, script.Parent, "ui", "tab-list").TabList
local v2 = false
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "TablistController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: RuntimeLib (copy), Flamework (copy), Signal (copy), KnitController (copy), TabList (copy)
    KnitController.constructor(p1)
    p1.Name = "TablistController"
    p1.tablistOpen = false
    p1.NewScoreboardSnapshot = Signal.new()

    p1.openTablist = function() -- line: 38
        -- upvalues: p1 (copy), Flamework (copy), TabList (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "TabList",
            app = TabList
        }, {})
        p1.tablistOpen = true
    end

    p1.closeTablist = function() -- line: 45
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("TabList")
        p1.tablistOpen = false
    end

    p1.toggleTablist = function() -- line: 49
        -- upvalues: p1 (copy)
        if p1.tablistOpen then
            p1.closeTablist()
        else
            p1.openTablist()
        end

        p1.tablistOpen = not p1.tablistOpen
    end

    p1.getLatestScoreboardSnapshot = function() -- line: 57
        -- upvalues: p1 (copy)
        return p1.latestSnapshot
    end

    p1.waitForScoreboardSnapshot = function() -- line: 60
        -- upvalues: p1 (copy), RuntimeLib (copy)
        return RuntimeLib.Promise.new(function(p2) -- line: 61
            -- upvalues: p1 (copy)
            if p1.latestSnapshot then
                p2(p1.latestSnapshot)
            else
                p2(({ p1.NewScoreboardSnapshot:Wait() })[1])
            end
        end)
    end
end

function self.KnitStart(p3) -- line: 71
    -- upvalues: v1 (copy), ContextActionService (copy), StarterGui (copy), UserInputService (copy), ClientStore (copy), default (copy), PlaceUtil (copy), v2 (ref)
    if PlaceUtil.isLobbyServer() then
        v2 = true
    end

    if PlaceUtil.isAfkServer() then
        v2 = true
    end

    if v2 then
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)

        return nil
    end

    if not v2 then
        ContextActionService:BindAction("tab_list-toggle", function(_, p5, _) -- line: 86
            -- upvalues: p3 (copy), UserInputService (copy)
            if p5 == Enum.UserInputState.Begin then
                p3.openTablist()
            end

            if not (UserInputService.GamepadEnabled or p5 ~= Enum.UserInputState.End and p5 ~= Enum.UserInputState.Change and p5 ~= Enum.UserInputState.Cancel) then
                p3.closeTablist()
            end
        end, false, Enum.KeyCode.Tab, Enum.KeyCode.ButtonSelect)
    end

    default.Client:WaitFor("SendTablistSnapshot"):andThen(function(p7) -- line: 98
        -- upvalues: p3 (copy), v1 (copy), ClientStore (copy), default (copy)
        p7:Connect(function(p8) -- line: 99
            -- upvalues: p3 (copy), v1 (copy), ClientStore (copy)
            local v5 = v1.entries(p8.players)

            local function v6(p9, p10) -- line: 102
                local v7 = p10[1]
                local v8 = p10[2]

                p9[tonumber(v7)] = v8

                return p9
            end

            local t4 = {}

            for i = 1, #v5 do
                local v9 = v5[i]
                local _ = i - 1
                local v10 = v9[1]
                local v11 = v9[2]

                t4[tonumber(v10)] = v11
            end

            p8.players = t4

            local v12 = v1.entries(p8.players)

            local function v13(p11, p12) -- line: 118
                local v14 = p12[1]
                local v15 = p12[2]
                local offlinePlayerDisplay = v15.offlinePlayerDisplay

                if offlinePlayerDisplay ~= nil then
                    offlinePlayerDisplay = offlinePlayerDisplay.userId
                end

                if offlinePlayerDisplay ~= nil then
                    v14 = offlinePlayerDisplay
                end

                p11[v14] = v15.kills

                return p11
            end

            local t5 = {}

            for i = 1, #v12 do
                local v16 = v12[i]
                local _ = i - 1
                local v17 = v16[1]
                local v18 = v16[2]
                local offlinePlayerDisplay = v18.offlinePlayerDisplay

                if offlinePlayerDisplay ~= nil then
                    offlinePlayerDisplay = offlinePlayerDisplay.userId
                end

                if offlinePlayerDisplay ~= nil then
                    v17 = offlinePlayerDisplay
                end

                t5[v17] = v18.kills
            end

            local function v19(p13, p14) -- line: 141
                p13[p14[1]] = p14[2].eliminated

                return p13
            end

            local t6 = {}

            for i = 1, #v12 do
                local v20 = v12[i]
                local _ = i - 1

                t6[v20[1]] = v20[2].eliminated
            end

            ClientStore:dispatch({
                type = "BedwarsSetSome",
                data = {
                    kills = t5,
                    finalDeaths = t6
                }
            })

            local function v21(p15) -- line: 163
                -- upvalues: ClientStore (copy)
                local v22 = p15[1]
                local v23 = p15[2]

                if v23.kit then
                    ClientStore:dispatch({
                        type = "BedwarsSetKits",
                        userId = v22,
                        kit = v23.kit
                    })
                end
            end

            for v24, v25 in v12 do
                local _ = v24 - 1
                local v26 = v25[1]
                local v27 = v25[2]

                if v27.kit then
                    ClientStore:dispatch({
                        type = "BedwarsSetKits",
                        userId = v26,
                        kit = v27.kit
                    })
                end
            end

            local v28 = v1.entries(p8.teams)

            local function v29(p16) -- line: 179
                -- upvalues: ClientStore (copy)
                local v30 = p16[1]
                local v31 = p16[2]

                ClientStore:dispatch({
                    type = "BedwarsSetBedStatus",
                    teamId = tostring(v30),
                    bedStatus = v31.bedStatus
                })

                if v31.teamUpgrades then
                    ClientStore:dispatch({
                        type = "BedwarsSetTeamUpgrades",
                        teamId = tostring(v30),
                        teamUpgrades = v31.teamUpgrades
                    })
                end
            end

            for v32, v33 in v28 do
                v29(v33, v32 - 1, v28)
            end

            p3.latestSnapshot = p8
            p3.NewScoreboardSnapshot:Fire(p8)
        end)
        default.Client:Get("RequestTablistSnapshot"):SendToServer()
    end)
    default.Client:WaitFor("SendTablistPlayerUpdate"):andThen(function(p17) -- line: 206
        -- upvalues: ClientStore (copy)
        p17:Connect(function(p18, p19) -- line: 207
            -- upvalues: ClientStore (copy)
            if p19.isEliminated then
                ClientStore:dispatch({
                    type = "BedwarsSetFinalDeaths",
                    userId = p18,
                    dead = p19.isEliminated
                })
            end
        end)
    end)
    default.Client:WaitFor("SendTablistTeamUpdate"):andThen(function(p20) -- line: 219
        -- upvalues: ClientStore (copy)
        p20:Connect(function(p21, p22) -- line: 220
            -- upvalues: ClientStore (copy)
            ClientStore:dispatch({
                type = "BedwarsSetBedStatus",
                teamId = tostring(p21),
                bedStatus = p22.bedStatus
            })
        end)
    end)
    default.Client:WaitFor("SendTablistTeamsUpdate"):andThen(function(p23) -- line: 230
        -- upvalues: v1 (copy), ClientStore (copy)
        p23:Connect(function(p24) -- line: 231
            -- upvalues: v1 (copy), ClientStore (copy)
            local v34 = v1.entries(p24)

            local function v35(p25) -- line: 234
                -- upvalues: ClientStore (copy)
                local v36 = p25[1]
                local v37 = p25[2]

                ClientStore:dispatch({
                    type = "BedwarsSetBedStatus",
                    teamId = tostring(v36),
                    bedStatus = v37.bedStatus
                })
            end

            for v38, v39 in v34 do
                local _ = v38 - 1
                local v40 = v39[1]
                local v41 = v39[2]

                ClientStore:dispatch({
                    type = "BedwarsSetBedStatus",
                    teamId = tostring(v40),
                    bedStatus = v41.bedStatus
                })
            end
        end)
    end)
end

return {
    TablistController = KnitClient.CreateController(self.new())
}

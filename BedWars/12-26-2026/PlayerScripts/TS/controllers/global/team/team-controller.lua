-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, OfflinePlayerUtil = out.ColorUtil, out.OfflinePlayerUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "TeamController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TeamController"
    p1.teamNames = {}
    p1.teamDropdown = {
        map = {}
    }
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: RuntimeLib (copy), KnitClient (copy), v1 (copy), default (copy), ClientStore (copy), default2 (copy), PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        return nil
    end

    KnitClient.Controllers.ConnectController:waitForConnected()
    default2.Client:Get("TeamsUpdateEvent"):Connect(function(p3) -- line: 44
        -- upvalues: v1 (copy), default (copy), ClientStore (copy)
        default.Info("Teams update event")
        ClientStore:dispatch({
            type = "GameSetTeams",
            teams = v1.values(p3.teams)
        })
    end)
    default2.Client:Get("TeamAddMemberEvent"):Connect(function(p4, p5) -- line: 51
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "GameAddTeamMember",
            teamId = p4,
            player = p5
        })
    end)
    default2.Client:Get("TeamRemoveMemberEvent"):Connect(function(p6, p7) -- line: 58
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "GameRemoveTeamMember",
            teamId = p6,
            player = p7
        })
    end)

    local TablistController, MatchController = KnitClient.Controllers.TablistController, KnitClient.Controllers.MatchController

    if not TablistController or not MatchController then
        return nil
    end

    RuntimeLib.Promise.all({
        TablistController.waitForScoreboardSnapshot(),
        MatchController:getQueueTypeAsync()
    }):andThen(function(p8) -- line: 71
        -- upvalues: p2 (copy)
        local v4 = p8[1]

        p2:setupTeamsData(p8[2], v4)
    end)
end

function self.getTeams(_) -- line: 78
    -- upvalues: ClientStore (copy)
    return ClientStore:getState().Game.teams
end

function self.getTeam(_, p11) -- line: 81
    -- upvalues: ClientStore (copy)
    for v6, v7 in ClientStore:getState().Game.teams do
        local _ = v6 - 1

        if v7.id == p11 == true then
            return v7
        end
    end

    return nil
end

function self.getPlayerTeam(p12, p13) -- line: 97
    -- upvalues: GamePlayerUtil (copy)
    local v8 = GamePlayerUtil.getGamePlayer(p13):getTeamId()

    if v8 ~= "" and v8 then
        return p12:getTeam(v8)
    end
end

function self.getTeamById(_, p15) -- line: 103
    -- upvalues: ClientStore (copy)
    for v9, v10 in ClientStore:getState().Game.teams do
        local _ = v9 - 1

        if v10.id == p15 == true then
            return v10
        end
    end

    return nil
end

function self.getTeamNames(p16, p17) -- line: 119
    -- upvalues: ClientStore (copy)
    if #p16.teamNames ~= 0 then
        return p16.teamNames
    end

    local teams = ClientStore:getState().Game.teams

    local function v11(p18) -- line: 124
        return p18.name
    end

    local v13 = table.create(#teams)

    for v14, v15 in teams do
        local _ = v14 - 1

        v13[v14] = v15.name
    end

    table.sort(v13)
    p16.teamNames = v13

    if p17 then
        table.insert(p16.teamNames, 1, "Spectator")
    end

    return p16.teamNames
end

function self.getTeamDropdown(p19, p20) -- line: 142
    -- upvalues: ColorUtil (copy), v1 (copy), ClientStore (copy)
    if p19.teamDropdown.dropDownItems then
        return p19.teamDropdown
    end

    local teams = ClientStore:getState().Game.teams

    local function v16(p21, p22) -- line: 147
        -- upvalues: ColorUtil (copy)
        p21[p22.name] = {
            text = "<font color=\"" .. (ColorUtil.richTextColor(p22.color) .. "\">") .. p22.name .. "</font>",
            value = p22.id
        }

        return p21
    end

    local t4 = {}

    for i = 1, #teams do
        local v17 = teams[i]
        local _ = i - 1

        t4[v17.name] = {
            text = "<font color=\"" .. (ColorUtil.richTextColor(v17.color) .. "\">") .. v17.name .. "</font>",
            value = v17.id
        }
    end

    p19.teamDropdown.map = t4

    local t5 = {}
    local v18 = #t5

    for v19, v20 in p19.teamDropdown.map do
        v18 += 1
        t5[v18] = { v19, v20 }
    end

    local v21 = v1.values(t5)

    local function v22(p23) -- line: 174
        return p23[2]
    end

    local v24 = table.create(#v21)

    for v25, v26 in v21 do
        local _ = v25 - 1

        v24[v25] = v26[2]
    end

    local function v27(p24, p25) -- line: 183
        return p24.value < p25.value
    end

    table.sort(v24, v27)
    p19.teamDropdown.dropDownItems = v24

    if p20 then
        p19.teamDropdown.map.Spectator = {
            text = "Spectator",
            value = "Spectator"
        }
        table.insert(p19.teamDropdown.dropDownItems, 1, {
            text = "Spectator",
            value = "Spectator"
        })
    end

    return p19.teamDropdown
end

function self.setupTeamsData(_, p27, p28) -- line: 201
    -- upvalues: ColorUtil (copy), OfflinePlayerUtil (copy), v1 (copy), Players (copy), ClientStore (copy), getQueueMeta (copy), GamePlayerUtil (copy)
    if #ClientStore:getState().Game.teams ~= 0 then
        return nil
    end

    local v28 = getQueueMeta(p27)

    if not v28 then
        return nil
    end

    local t7 = {}
    local teams = v28.teams

    local function v29(p29) -- line: 213
        -- upvalues: t7 (copy), ColorUtil (copy)
        local t8 = {
            id = p29.id,
            name = p29.displayName,
            members = {},
            color = ColorUtil.hexColor(p29.colorHex)
        }

        t7[p29.id] = t8
    end

    for v30, v31 in teams do
        v29(v31, v30 - 1, teams)
    end

    local Players2 = Players:GetPlayers()

    local function v32(p30) -- line: 228
        -- upvalues: t7 (copy), OfflinePlayerUtil (copy), GamePlayerUtil (copy)
        local v33 = GamePlayerUtil.getGamePlayer(p30)
        local v34 = v33:getTeamId()
        local v35 = if v34 == "" then v34 else v34 and v33:isInGame()

        if v35 ~= "" and v35 then
            local v36 = t7[v34]

            if v36 ~= nil then
                v36.members[p30.UserId] = OfflinePlayerUtil.getOfflinePlayer(p30)
            end
        end
    end

    for v37, player in Players2 do
        v32(player, v37 - 1, Players2)
    end

    local v38 = v1.entries(p28.players)

    local function v39(p31) -- line: 251
        -- upvalues: t7 (copy), OfflinePlayerUtil (copy), Players (copy)
        local v40 = p31[1]
        local v41 = p31[2]
        local teamId = v41.teamId
        local v42, v43

        if teamId == "" then
            v43 = true
        elseif teamId then
            local PlayerByUserId = Players:GetPlayerByUserId(v40)

            v42 = v41.offlinePlayerDisplay or PlayerByUserId and OfflinePlayerUtil.getOfflinePlayer(PlayerByUserId)
            v43 = false
        else
            v43 = true
        end

        if v43 then
            return
        end

        if not v42 then
            return nil
        end

        local v44 = t7[v41.teamId]

        if not (if v44 == nil then v44 else v44.members[v40]) and v44 ~= nil then
            v44.members[v40] = v42
        end
    end

    for v45, v46 in v38 do
        v39(v46, v45 - 1, v38)
    end

    ClientStore:dispatch({
        type = "GameSetTeams",
        teams = v1.values(t7)
    })
end

return {
    TeamController = KnitClient.CreateController(self.new())
}

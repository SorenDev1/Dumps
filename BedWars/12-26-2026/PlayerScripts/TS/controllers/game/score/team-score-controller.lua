-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "TeamScoreController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TeamScoreController"
    p1.scoresFolder = nil
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: default (copy), Workspace (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    task.spawn(function() -- line: 30
        -- upvalues: p2 (copy), default (copy), Workspace (copy), ClientStore (copy)
        local v3 = Workspace:WaitForChild("TeamScores", 10)

        if not v3 then
            default.Warn("TeamScoreController: \"TeamScores\" did not appear under " .. Workspace:GetFullName())

            return nil
        end

        p2.scoresFolder = v3

        local t4 = {}

        for _, child in p2.scoresFolder:GetChildren() do
            p2:hookScoreInstance(child)
            table.insert(t4, child)
        end

        local t5 = {
            type = "GameSetTeamScores"
        }

        local function v4(p3) -- line: 48
            return {
                teamId = p3.Name,
                score = p3:GetAttribute("Score")
            }
        end

        local v6 = table.create(#t4)

        for v7, v8 in t4 do
            local _ = v7 - 1

            v6[v7] = {
                teamId = v8.Name,
                score = v8:GetAttribute("Score")
            }
        end

        t5.teamScores = v6
        ClientStore:dispatch(t5)
        p2.scoresFolder.ChildAdded:Connect(function(p4) -- line: 62
            -- upvalues: p2 (copy), ClientStore (copy)
            ClientStore:dispatch({
                type = "GameAddTeamScore",
                teamId = p4.Name,
                score = p4:GetAttribute("Score")
            })
            p2:hookScoreInstance(p4)
        end)
    end)
end

function self.getHighestTeamScore(p5) -- line: 73
    if not p5.scoresFolder then
        return nil
    end

    local Children = p5.scoresFolder:GetChildren()

    local function v9(p6, p7) -- line: 78
        return p6:GetAttribute("Score") > p7:GetAttribute("Score")
    end

    table.sort(Children, v9)

    local Score = Children[1]:GetAttribute("Score")
    local t6 = {}
    local n1 = 0

    for v10, v11 in Children do
        local _ = v10 - 1

        if v11:GetAttribute("Score") == Score == true then
            n1 += 1
            t6[n1] = v11
        end
    end

    return t6
end

function self.getTeamScores(p8) -- line: 100
    if not p8.scoresFolder then
        return nil
    end

    local t7 = {}

    for _, child in p8.scoresFolder:GetChildren() do
        table.insert(t7, child)
    end

    return t7
end

function self.hookScoreInstance(_, p10) -- line: 112
    -- upvalues: ClientSyncEvents (copy), ClientStore (copy)
    p10:GetAttributeChangedSignal("Score"):Connect(function(p11) -- line: 113
        -- upvalues: p10 (copy), ClientSyncEvents (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "GameUpdateTeamScore",
            teamId = p10.Name,
            score = p10:GetAttribute("Score")
        })
        ClientSyncEvents.TeamScoreChange:fire(p10, p11)
    end)
end

KnitClient.CreateController(self.new())

return nil

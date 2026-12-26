-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchCollectionTag = out.GameQueryUtil, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "TeammateHighlightController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TeammateHighlightController"
    p1.highlightMaid = Maid.new()
    p1.highlightMap = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.setupTeamHighlightSystem(p3) -- line: 56
    -- upvalues: Players (copy), ClientSyncEvents (copy), ClientStore (copy), MatchState (copy)
    ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 57
        -- upvalues: p3 (copy), MatchState (copy)
        if p4.matchState ~= MatchState.RUNNING then
            return nil
        end

        p3:disableTeammateHighlights()
        p3:watchTeammateHighlights()
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("Team"):Connect(function() -- line: 65
        -- upvalues: p3 (copy), ClientStore (copy), MatchState (copy)
        if ClientStore:getState().Game.matchState == MatchState.PRE then
            return nil
        end

        p3:disableTeammateHighlights()
        p3:watchTeammateHighlights()
    end)
end

function self.highlightInstances(p5, p6) -- line: 73
    -- upvalues: Maid (copy), make (copy), Players (copy)
    local v3 = Maid.new()

    local function v4(p7) -- line: 76
        -- upvalues: p5 (copy), v3 (copy), make (copy), Players (copy)
        if p7 == Players.LocalPlayer.Character then
            return nil
        end

        local v5 = make("Highlight", {
            Name = "TeammateHighlight",
            FillTransparency = 0.5,
            OutlineTransparency = 1,
            Parent = p7,
            FillColor = Color3.fromRGB(0, 255, 0),
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        })

        p5.highlightMap[p7] = v5
        v3:GiveTask(v5)
        v3:GiveTask(function() -- line: 93
            -- upvalues: p7 (copy), p5 (copy)
            p5.highlightMap[p7] = nil
        end)
    end

    for v6, v7 in p6 do
        v4(v7, v6 - 1, p6)
    end

    return v3
end

function self.removeHighlightFromInstances(_, p9) -- line: 104
    local function v8(p10) -- line: 106
        local TeammateHighlight = p10:FindFirstChild("TeammateHighlight")

        if TeammateHighlight ~= nil then
            TeammateHighlight:Destroy()
        end
    end

    for v9, v10 in p9 do
        local _ = v9 - 1
        local TeammateHighlight = v10:FindFirstChild("TeammateHighlight")

        if TeammateHighlight ~= nil then
            TeammateHighlight:Destroy()
        end
    end
end

function self.enableHighlight(p11, p12) -- line: 116
    for v11, v12 in p12 do
        local _ = v11 - 1
        local v13 = p11.highlightMap[v12]

        if v13 then
            v13.Enabled = true
        end
    end
end

function self.disableHighlight(p13, p14) -- line: 130
    for v14, v15 in p14 do
        local _ = v14 - 1
        local v16 = p13.highlightMap[v15]

        if v16 then
            v16.Enabled = false
        end
    end
end

function self.watchTeammateHighlights(p15) -- line: 144
    -- upvalues: WatchCollectionTag (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), EntityUtil (copy)
    local Team = Players.LocalPlayer:GetAttribute("Team")

    if Team == 0 or Team ~= Team or not Team or not KnitClient2.Controllers.TeamController:getTeamById((tostring(Team))) then
        return nil
    end

    p15.highlightMaid:GiveTask(CollectionService:GetInstanceRemovedSignal("TEAM_" .. tostring(Team)):Connect(function(p16) -- line: 153
        -- upvalues: p15 (copy)
        p15:removeHighlightFromInstances({
            p16
        })
    end))
    p15.highlightMaid:GiveTask(WatchCollectionTag("TEAM_" .. tostring(Team), function(p17) -- line: 156
        -- upvalues: p15 (copy), EntityUtil (copy)
        local v18 = EntityUtil:getLocalPlayerEntity()

        if v18 ~= nil then
            v18 = v18:isDead()
        end

        if v18 then
            return nil
        end

        local v19 = EntityUtil:getEntity(p17)

        if v19 ~= nil then
            v19 = v19:isPlayer()
        end

        if not v19 then
            return nil
        end

        p15:highlightInstances({
            p17
        })
    end))

    local v20 = true

    p15.highlightMaid:GiveTask(function() -- line: 175
        -- upvalues: v20 (ref)
        v20 = false
    end)
    task.spawn(function() -- line: 178
        -- upvalues: p15 (copy), Team (copy), v20 (ref), CollectionService (copy), Players (copy), EntityUtil (copy)
        repeat
            local Tagged = CollectionService:GetTagged("TEAM_" .. tostring(Team))

            local function v21(p18) -- line: 182
                -- upvalues: p15 (copy), Players (copy), EntityUtil (copy)
                if p18 == Players.LocalPlayer.Character then
                    return nil
                end

                local v22 = EntityUtil:getEntity(p18)

                if not v22 or not v22:isPlayer() then
                    return nil
                end

                if p15:canCameraSee(v22) then
                    p15:disableHighlight({ v22:getInstance() })
                else
                    p15:enableHighlight({ v22:getInstance() })
                end
            end

            for v23, v24 in Tagged do
                v21(v24, v23 - 1, Tagged)
            end

            local v25 = v20 and task.wait(0.5)
        until v25 == 0 or v25 ~= v25 or not v25
    end)
end

function self.disableTeammateHighlights(p19) -- line: 209
    p19.highlightMaid:DoCleaning()
end

function self.canCameraSee(_, p21) -- line: 212
    -- upvalues: GameQueryUtil (copy), Players (copy), Workspace (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return false
    end

    local v26 = p21:getInstance()
    local v27 = p21:getInstance():FindFirstChild("Head") or v26
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return false
    end

    local v28, v29 = CurrentCamera:WorldToViewportPoint(v26:GetPivot().Position)

    if not v29 then
        return false
    end

    local v30 = CurrentCamera:ViewportPointToRay(v28.X, v28.Y, 0)
    local v31 = RaycastParams.new()

    v31.FilterDescendantsInstances = { Character, v26, v27 }
    v31.FilterType = Enum.RaycastFilterType.Exclude

    return not GameQueryUtil:raycast(v30.Origin, v27:GetPivot().Position - v30.Origin, v31)
end

KnitClient.CreateController(self.new())

return nil

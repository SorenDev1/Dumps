-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local StringUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "LobbyEventCountdownController"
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
    -- upvalues: KnitController (copy), EventMeta (copy), EventType (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyEventCountdownController"
    p1.shouldActive = true
    p1.eventType = EventType.THANKSGIVING_2026
    p1.eventMeta = EventMeta[p1.eventType]
    p1.startTime = p1.eventMeta.startDate
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)

    if not p2.eventMeta.active then
        return nil
    end

    task.spawn(function() -- line: 39
        -- upvalues: p2 (copy)
        return p2:setupCornucopiaCountdown()
    end)
end

function self.setupCornucopiaCountdown(p3) -- line: 113
    -- upvalues: Workspace (copy), EventMeta (copy), EventType (copy), Thanksgiving2026Constants (copy), PlaceUtil (copy)
    local v3 = EventMeta[EventType.THANKSGIVING_2026]

    if v3.active and PlaceUtil.isLobbyServer() then
        local v4 = os.clock() + 30
        local Lobby

        while true do
            Lobby = Workspace:FindFirstChild("Lobby")

            if Lobby ~= nil then
                Lobby = Lobby:FindFirstChild(Thanksgiving2026Constants.LOBBY_FOLDER_NAME, true)
            end

            if Lobby ~= nil then
                Lobby = Lobby:FindFirstChild("CornucopiaCountdownBoard")
            end

            if Lobby or v4 <= os.clock() then
                break
            end

            task.wait(1)
        end

        if Lobby then
            local v5 = Lobby:WaitForChild("CountdownPart", 3)
            local v6

            if v5 ~= nil then
                v6 = v5:WaitForChild("SurfaceGui", 3)

                if v6 ~= nil then
                    v6 = v6:WaitForChild("CountdownText", 3)
                end
            else
                v6 = v5
            end

            local v7 = if v6 ~= nil then v6 elseif v5 == nil then v5 else v5:FindFirstChildWhichIsA("TextLabel", true)

            if v7 then
                while true do
                    v7.Text = p3:getTime(v3.endDate, "Ended")

                    if not (os.time() >= v3.endDate) then
                        local v8 = task.wait(1)

                        if v8 ~= 0 and v8 == v8 and v8 then
                            continue
                        end
                    end

                    break
                end

                return
            end

            warn("[LobbyEventCountdownController] CornucopiaCountdownBoard.CountdownPart has no text label")
        else
            warn("[LobbyEventCountdownController] Could not find ThanksGiving.CornucopiaCountdownBoard in the lobby")
        end
    end

    return nil
end

function self.getTime(_, p5, p6) -- line: 177
    -- upvalues: StringUtil (copy)
    local v10 = math.max(0, p5 - os.time())

    if v10 == 0 then
        return p6
    end

    return StringUtil.formatCountdownTime(v10, {
        days = true,
        hours = true,
        seperator = " : "
    })
end

function self.onEventStart(_) -- line: 188
end

KnitClient.CreateController(self.new())

return nil

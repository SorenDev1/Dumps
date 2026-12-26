-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local UserInputService, Workspace = services.UserInputService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "ScriptInputController"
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
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "ScriptInputController"
    p1.trackedKeyCodeSet = {}
    p1.pressedKeyCodeSet = {}
    p1.lastKeyCodeBeganMap = {}
    p1.lastKeyCodeEndedMap = {}
    p1.lastClientTimestampMap = {}
    p1.inputEvent = default.Client:Get("ScriptTrackedInputEvent")
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: Flamework (copy), UserInputService (copy), KnitController (copy), BedwarsAppIds (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("ScriptStartTrackingInput", function(p3) -- line: 37
        -- upvalues: p2 (copy)
        p2.trackedKeyCodeSet[p3.keyCode] = true
    end)
    default.Client:OnEvent("ScriptEndTrackingInput", function(p4) -- line: 42
        -- upvalues: p2 (copy)
        p2.trackedKeyCodeSet[p4.keyCode] = nil
        p2.pressedKeyCodeSet[p4.keyCode] = nil
        p2.lastKeyCodeBeganMap[p4.keyCode] = nil
        p2.lastKeyCodeEndedMap[p4.keyCode] = nil
        p2.lastClientTimestampMap[p4.keyCode] = nil
    end)
    UserInputService.InputBegan:Connect(function(p5, p6) -- line: 59
        -- upvalues: p2 (copy), Flamework (copy), UserInputService (copy), BedwarsAppIds (copy)
        if p6 or UserInputService:GetFocusedTextBox() ~= nil or Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.SCRIPT_EDITOR) then
            return nil
        end

        local KeyCode = p5.KeyCode
        local elapsed, v3, v4

        if p2.trackedKeyCodeSet[KeyCode] ~= nil then
            if p2.pressedKeyCodeSet[KeyCode] ~= nil then
                v4 = true
            else
                elapsed = os.clock()
                v3 = p2.lastKeyCodeBeganMap[KeyCode]

                if v3 == nil then
                    v3 = -1
                end

                v4 = false
            end
        else
            v4 = true
        end

        if v4 or elapsed - v3 < 0.005 then
            return nil
        end

        p2.lastKeyCodeBeganMap[KeyCode] = os.clock()
        p2.pressedKeyCodeSet[KeyCode] = true
        p2.inputEvent:SendToServer({
            activationTime = "began",
            keyCode = KeyCode,
            clientTimestamp = p2:getNextClientTimestamp(KeyCode)
        })
    end)
    UserInputService.InputEnded:Connect(function(p7) -- line: 85
        -- upvalues: p2 (copy)
        local KeyCode = p7.KeyCode

        if p2.trackedKeyCodeSet[KeyCode] == nil or p2.pressedKeyCodeSet[KeyCode] == nil then
            return nil
        end

        local elapsed = os.clock()
        local v5 = p2.lastKeyCodeEndedMap[KeyCode]

        if v5 == nil then
            v5 = -1
        end

        if elapsed - v5 < 0.005 then
            return nil
        end

        p2.lastKeyCodeEndedMap[KeyCode] = os.clock()
        p2.pressedKeyCodeSet[KeyCode] = nil
        p2.inputEvent:SendToServer({
            activationTime = "ended",
            keyCode = KeyCode,
            clientTimestamp = p2:getNextClientTimestamp(KeyCode)
        })
    end)
end

function self.getNextClientTimestamp(p8, p9) -- line: 109
    -- upvalues: Workspace (copy)
    local v6 = p8.lastClientTimestampMap[p9]
    local ServerTimeNow = Workspace:GetServerTimeNow()

    if v6 ~= nil and ServerTimeNow <= v6 then
        ServerTimeNow = v6 + 1E-06
    end

    p8.lastClientTimestampMap[p9] = ServerTimeNow

    return ServerTimeNow
end

KnitClient.CreateController(self.new())

return nil

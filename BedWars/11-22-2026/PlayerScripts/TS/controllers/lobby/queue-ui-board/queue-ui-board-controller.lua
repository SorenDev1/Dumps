-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local StoreProvider = src2.StoreProvider
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local OneForAllUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "one-for-all", "one-for-all-util").OneForAllUtil
local QueueUiBoard = RuntimeLib.import(script, script.Parent, "ui", "queue-ui-board").QueueUiBoard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "QueueUiBoardController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "QueueUiBoardController"
    p1.queuePart = {}
    p1.queueBoard = {}
    p1.uiBacklog = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: ResetTime (copy), Workspace (copy), KnitController (copy), OneForAllUtil (copy)
    KnitController.KnitStart(p2)
    task.spawn(function() -- line: 37
        -- upvalues: p2 (copy), ResetTime (copy), Workspace (copy), OneForAllUtil (copy)
        local v3 = Workspace:WaitForChild("Lobby", 10)

        if v3 ~= nil then
            v3 = v3:WaitForChild("Queues", 15)
        end

        if v3 == nil then
            return
        end

        local Children = v3:GetChildren()

        local function v4(p3) -- line: 47
            -- upvalues: p2 (copy), ResetTime (copy), OneForAllUtil (copy)
            local Name = p3.Name

            if not p3:IsA("BasePart") then
                return
            end

            ResetTime.new(OneForAllUtil.getCurrTimestamp() - OneForAllUtil.pickInterval)
            p2.queuePart[Name] = p3

            local v5 = p2.uiBacklog[Name]

            if v5 then
                p2:displayUI(Name, p3, v5.hook, v5.props, v5.config)
            end
        end

        for v6, v7 in Children do
            v4(v7, v6 - 1, Children)
        end
    end)
end

function self.mountUI(p4, p5, p6, p7, p8) -- line: 68
    local v8 = p4.queuePart[p5]

    if v8 then
        p4:displayUI(p5, v8, p6, p7, p8)
    else
        p4.uiBacklog[p5] = {
            hook = p6,
            props = p7,
            config = p8
        }
    end
end

function self.displayUI(p9, p10, p11, p12, p13, p14) -- line: 85
    -- upvalues: src (copy), src2 (copy), StoreProvider (copy), ClientStore (copy), QueueUiBoard (copy)
    local v9 = p9.queueBoard[p10]

    if v9 then
        src.update(v9, src.createElement(QueueUiBoard, {
            Adornee = p11,
            uiHook = p12,
            hookProps = if p13 then p13(ClientStore:getState()) else {},
            config = p14
        }))
    else
        local v10 = src2.connect(function(p15, _) -- line: 90
            -- upvalues: p11 (copy), p12 (copy), p13 (copy), p14 (copy)
            return {
                Adornee = p11,
                uiHook = p12,
                hookProps = if p13 then p13(p15) else {},
                config = p14
            }
        end)(QueueUiBoard)
        local v11 = src.mount(src.createElement(StoreProvider, {
            store = ClientStore
        }, { src.createElement(v10) }), p11)

        p9.queueBoard[p10] = v11
    end
end

KnitClient.CreateController(self.new())

return nil

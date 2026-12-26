-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local LobbyEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").LobbyEvents
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local QueueRegionButton = RuntimeLib.import(script, script.Parent, "ui", "region-button").QueueRegionButton
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "RegionController"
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
    p1.Name = "RegionController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: RuntimeLib (copy), LobbyEvents (copy), KnitController (copy), ClientStore (copy), default2 (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if PlaceUtil.isGameServer() then
        RuntimeLib.Promise.defer(function() -- line: 35
            -- upvalues: p2 (copy), ClientStore (copy), default2 (copy)
            default2.Client:WaitFor("FetchServerRegion"):andThen(function(p3) -- line: 37
                -- upvalues: p2 (copy), ClientStore (copy)
                local v3 = p3:CallServer()

                if v3 == nil then
                    return nil
                end

                ClientStore:dispatch({
                    type = "SetServerRegion",
                    serverRegion = v3
                })
                p2:mountServerRegionDisplay(v3)
            end)
        end)
    elseif PlaceUtil.isLobbyServer() then
        LobbyEvents.client.deviceInfoUpdate:connect(function(p4) -- line: 51
            -- upvalues: p2 (copy)
            if p4.deviceInfo then
                p2:mountQueueRegionDisplay(p4.deviceInfo)
            end
        end)
    end
end

function self.mountServerRegionDisplay(_, p6) -- line: 58
    -- upvalues: default (copy), ColorUtil (copy), src (copy), Players (copy)
    local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v4 then
        default.Warn("[RegionController] Timed out waiting for LocalPlayer.PlayerGui; skipping server region UI")

        return nil
    end

    src.mount(src.createFragment({
        ServerRegionDisplay = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            ServerRegionText = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                TextTransparency = 0.4,
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.fromScale(0.99, 0.99),
                Size = UDim2.fromScale(0.065, 0.05),
                Text = "<b>REGION: " .. p6 .. "</b>",
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 16
                })
            })
        })
    }), v4)
end

function self.mountQueueRegionDisplay(_, p8) -- line: 89
    -- upvalues: default (copy), src (copy), Players (copy), QueueRegionButton (copy)
    local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v5 then
        default.Warn("[RegionController] Timed out waiting for LocalPlayer.PlayerGui; skipping queue region UI")

        return nil
    end

    src.mount(src.createElement(QueueRegionButton, {
        Region = p8.region
    }), v5)
end

KnitClient.CreateController(self.new())

return nil

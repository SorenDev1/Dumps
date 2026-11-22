-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "FreecamController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FreecamController"
    p1.freecamMaid = Maid.new()
    p1.lobbyHudHidden = false
    p1.lobbyHudHiddenId = "freecam"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: Workspace (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    Workspace:GetAttributeChangedSignal("FreecamEnabled"):Connect(function(_) -- line: 35
        -- upvalues: p2 (copy), Workspace (copy)
        if not Workspace:GetAttribute("FreecamEnabled") then
            p2:disableFreecam()
        end
    end)
end

function self.enableFreecamController(p4) -- line: 42
    -- upvalues: default (copy), KnitClient (copy), src (copy), Players (copy), Workspace (copy), PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() and not p4.lobbyHudHidden then
        KnitClient.Controllers.LobbyHudController:hideLobbyHud(p4.lobbyHudHiddenId)
        p4.lobbyHudHidden = true
    end

    Workspace:SetAttribute("FreecamControllerEnabled", true)

    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("[FreecamController] PlayerGui was not available after 5 seconds.")

        return nil
    end

    local v4 = src.mount(src.createFragment({
        ExitFreecamGui = src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 1000
        }, {
            ExitFreecamButton = src.createElement("ImageButton", {
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 0.95),
                Size = UDim2.fromScale(0.1, 0.1),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                BackgroundTransparency = 0.3,
                BorderSizePixel = 0,
                [src.Event.Activated] = function() -- line: 66
                    -- upvalues: p4 (copy)
                    p4:disableFreecam()
                end
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 3.8545454545454545
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.5, 0)
                }),
                src.createElement("TextLabel", {
                    Text = "Exit Freecam",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(0.8, 0.6),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.GothamMedium
                })
            })
        })
    }), v3)

    p4.freecamMaid:GiveTask(function() -- line: 89
        -- upvalues: v4 (copy), src (copy)
        src.unmount(v4)
    end)
end

function self.disableFreecam(p5) -- line: 93
    -- upvalues: KnitClient (copy), Workspace (copy)
    Workspace:SetAttribute("FreecamControllerEnabled", false)
    p5.freecamMaid:DoCleaning()

    if p5.lobbyHudHidden then
        KnitClient.Controllers.LobbyHudController:unhideLobbyHud(p5.lobbyHudHiddenId)
        p5.lobbyHudHidden = false
    end
end

KnitClient.CreateController(self.new())

return nil

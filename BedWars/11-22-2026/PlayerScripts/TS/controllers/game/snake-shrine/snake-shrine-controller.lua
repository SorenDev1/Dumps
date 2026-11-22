-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, AudioManager, WatchCollectionTag = out.DeviceUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "SnakeShrineController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy), LoggerProvider (copy)
    KnitController.constructor(p1)
    p1.Name = "SnakeShrineController"
    p1.logger = LoggerProvider.getLogger("SnakeShrineController")
    p1.shrinePromptsByTeam = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: Flamework (copy), DeviceUtil (copy), WatchCollectionTag (copy), KnitClient (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), default (copy)
    KnitController.KnitStart(p2)

    if KnitClient.Controllers.SpectateController:isSpectating() then
        return nil
    end

    WatchCollectionTag("SnakeShrine", function(p3) -- line: 40
        -- upvalues: p2 (copy), Flamework (copy), DeviceUtil (copy), KnitClient (copy), BedwarsAppIds (copy)
        local Team = p3:GetAttribute("Team")

        if Team == "" or not Team then
            p2.logger:Error("Failed to get team for snake shrine")
        else
            local v3 = KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
                ActionText = "Open",
                ObjectText = "Snake Shrine",
                RequiresLineOfSight = false,
                MaxActivationDistance = 8,
                Parent = p3,
                ClickablePrompt = DeviceUtil.isMobileControls()
            })

            v3.Triggered:Connect(function(p4) -- line: 51
                -- upvalues: p3 (copy), Team (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                local v4 = KnitClient.Controllers.TeamController:getPlayerTeam(p4)

                if v4 ~= nil then
                    v4 = v4.name
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.SNAKE_SHRINE, {
                    TeamId = Team,
                    IsHomeBase = Team == v4,
                    SnakeShrineInstance = p3
                })
            end)
            p2.shrinePromptsByTeam[Team] = v3
        end
    end)
    default.Client:Get("SnakeShrinePurchaseStateUpdate"):Connect(function(p5) -- line: 68
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "UpdateSnakeShrinePurchaseState",
            costMultipliers = p5.purchaseMultipliers,
            buffCounts = p5.buffCount,
            activeBuffCounts = p5.activeBuffCount
        })
    end)
    ClientStore.changed:connect(function(p6, p7) -- line: 76
        -- upvalues: p2 (copy)
        local myTeam = p6.Game.myTeam

        if myTeam ~= nil then
            myTeam = myTeam.id
        end

        local myTeam2 = p7.Game.myTeam

        if myTeam2 ~= nil then
            myTeam2 = myTeam2.id
        end

        if myTeam ~= myTeam2 or p6.Game.spectating then
            p2:resetPrompts()
        end
    end)
    default.Client:Get("SnakeFountainEffect"):Connect(function(p8) -- line: 93
        -- upvalues: p2 (copy)
        p2:snakeFountainEffect(p8.instance)
    end)
end

function self.resetPrompts(p9) -- line: 97
    -- upvalues: ClientStore (copy)
    local myTeam = ClientStore:getState().Game.myTeam

    if myTeam ~= nil then
        myTeam = myTeam.id
    end

    for v5, v6 in p9.shrinePromptsByTeam do
        v6.Enabled = v5 == myTeam
    end
end

function self.snakeFountainEffect(_, p11) -- line: 111
    -- upvalues: AudioManager (copy), GameSound (copy)
    local InEffect = p11:GetAttribute("InEffect")

    if InEffect ~= 0 and InEffect == InEffect and InEffect ~= "" and InEffect then
        return nil
    end

    p11:SetAttribute("InEffect", true)

    local eyes = p11:FindFirstChild("eyes")

    if eyes then
        eyes.Material = Enum.Material.Neon
    end

    local Descendants = p11:GetDescendants()

    local function v7(p12) -- line: 122
        if p12.Name == "Water" and p12:IsA("Beam") then
            p12.Color = ColorSequence.new(Color3.fromRGB(10, 255, 56))
        end
    end

    for v8, v9 in Descendants do
        local _ = v8 - 1

        if v9.Name == "Water" and v9:IsA("Beam") then
            v9.Color = ColorSequence.new(Color3.fromRGB(10, 255, 56))
        end
    end

    task.delay(5, function() -- line: 130
        -- upvalues: p11 (copy), eyes (copy)
        if eyes then
            eyes.Material = Enum.Material.Plastic
        end

        local Descendants = p11:GetDescendants()

        local function v10(p13) -- line: 135
            if p13.Name == "Water" and p13:IsA("Beam") then
                p13.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
            end
        end

        for v11, v12 in Descendants do
            local _ = v11 - 1

            if v12.Name == "Water" and v12:IsA("Beam") then
                v12.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
            end
        end

        p11:SetAttribute("InEffect", false)
    end)
    AudioManager:playAudio(GameSound.SNAKE_SHRINE_TRIBUTE, {
        volumeMultiplier = 0.3,
        position = p11.Position
    })
end

KnitClient.CreateController(self.new())

return nil

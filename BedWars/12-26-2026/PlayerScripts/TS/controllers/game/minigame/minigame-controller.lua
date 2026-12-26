-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local FadeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "fade", "fade-util").FadeUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta")
local getMinigameMeta, MinigameType = v1.getMinigameMeta, v1.MinigameType
local MinigameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-util").MinigameUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ColorBlockHUD = RuntimeLib.import(script, script.Parent, "ui", "color-block-hud").ColorBlockHUD
local IceFishingHUD = RuntimeLib.import(script, script.Parent, "ui", "ice-fishing-hud").IceFishingHUD
local MinigameInfo = RuntimeLib.import(script, script.Parent, "ui", "minigame-info").MinigameInfo
local MinigameTeamScoreHud = RuntimeLib.import(script, script.Parent, "ui", "minigame-team-score-hud").MinigameTeamScoreHud
local SnowboardingHUD = RuntimeLib.import(script, script.Parent, "ui", "snowboarding-hud").SnowboardingHUD
local v2 = Color3.fromRGB(248, 246, 240)
local t1 = {
    [MinigameType.COLOR_BLOCK] = src2.createElement(ColorBlockHUD),
    [MinigameType.ICE_FISHING] = src2.createElement(IceFishingHUD),
    [MinigameType.SNOWBOARDING] = src2.createElement(SnowboardingHUD)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "MinigameController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 54
    -- upvalues: Signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MinigameController"
    p1.scoreUpdateSignal = Signal.new()
    p1.minigameActive = false
    p1.eliminated = false
end

function self.KnitStart(p2) -- line: 61
    -- upvalues: KnitClient (copy), Players (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    p2:listenForMinigameSelected()
    p2:listenForMinigameStarted()
    p2:listenForMinigameEnded()
    default2.Client:WaitFor("WinterMinigameTeamScoreUpdate"):expect():Connect(function(p3) -- line: 67
        -- upvalues: p2 (copy)
        p2.scoreSnapshot = p3.scoreUpdate
        p2.scoreUpdateSignal:Fire(p3.scoreUpdate)
    end)
    default2.Client:WaitFor("MinigamePlayerEliminated"):expect():Connect(function(p4) -- line: 71
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        if p4 ~= Players.LocalPlayer.UserId then
            return
        end

        p2.eliminated = true
        KnitClient.Controllers.SpectateUIController:setLobbyButtonsVisiblity(true)
        KnitClient.Controllers.MinigameTeamController:updateActionBar("You have been eliminated", Color3.fromRGB(255, 51, 51))
    end)
end

function self.isEliminated(p5) -- line: 79
    return p5.eliminated
end

function self.isMinigameActive(p6) -- line: 82
    return p6.minigameActive
end

function self.listenForMinigameSelected(p7) -- line: 85
    -- upvalues: default2 (copy)
    default2.Client:WaitFor("MinigameSelected"):expect():Connect(function(p8) -- line: 86
        -- upvalues: p7 (copy)
        p7:minigameStartFade(p8.minigame)
    end)
end

function self.listenForMinigameStarted(p9) -- line: 90
    -- upvalues: KnitClient (copy), getMinigameMeta (copy), default2 (copy)
    default2.Client:WaitFor("MinigameStarted"):expect():Connect(function(p10) -- line: 91
        -- upvalues: p9 (copy), KnitClient (copy), getMinigameMeta (copy)
        p9.minigameActive = true

        local teamScoresHud = getMinigameMeta(p10.minigame.type).teamScoresHud

        if teamScoresHud ~= nil then
            teamScoresHud = teamScoresHud.disable
        end

        if not teamScoresHud then
            p9:displayMinigameHUD(p10.minigame)
        end

        if not p9:isEliminated() then
            KnitClient.Controllers.SpectateUIController:setLobbyButtonsVisiblity(false)
        end

        KnitClient.Controllers.WinterEventController:enableThirdPersonMode(12)
    end)
end

function self.listenForMinigameEnded(p11) -- line: 107
    -- upvalues: KnitClient (copy), default2 (copy)
    default2.Client:WaitFor("MinigameEnded"):expect():Connect(function(_) -- line: 108
        -- upvalues: p11 (copy), KnitClient (copy)
        p11.minigameActive = false
        p11:hideMinigameHUD()
        KnitClient.Controllers.WinterEventController:disableStaticWinterEffectStrength()
        p11:minigameEndFade()
        p11.scoreSnapshot = nil

        if not p11:isEliminated() then
            KnitClient.Controllers.WinterEventController:forceFirstPersonMode()
        end
    end)
end

function self.minigameStartFade(p13, p14) -- line: 119
    -- upvalues: KnitClient (copy), FadeUtil (copy), MinigameType (copy), v2 (copy)
    if p14.type ~= MinigameType.SNOWBOARDING then
        task.delay(0.5, function() -- line: 122
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.WinterEventController:setStaticWinterEffectStrength(0.35)
        end)
    end

    FadeUtil:fade(0.5, 3, 0.5, v2):andThen(function() -- line: 127
        -- upvalues: p13 (copy), p14 (copy)
        p13:displayMinigameInfo(p14)
    end)
end

function self.minigameEndFade(_) -- line: 132
    -- upvalues: FadeUtil (copy), v2 (copy)
    FadeUtil:fade(0.5, 3, 0.5, v2)
end

function self.displayMinigameInfo(p16, p17) -- line: 135
    -- upvalues: default (copy), AudioManager (copy), src2 (copy), Players (copy), MinigameUtil (copy), GameSound (copy), MinigameInfo (copy)
    p16:hideMinigameInfo()

    local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v5 then
        default.Warn("MinigameController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    p16.infoTree = src2.mount(src2.createElement(MinigameInfo, {
        minigame = p17,
        startTime = os.time() + MinigameUtil.INFO_SCREEN_DURATION
    }), v5)
    task.delay(MinigameUtil.INFO_SCREEN_DURATION, function() -- line: 148
        -- upvalues: p16 (copy), AudioManager (copy), GameSound (copy)
        p16:hideMinigameInfo()
        AudioManager:playAudio(GameSound.COUNTDOWN_GAMESTART)
    end)
end

function self.displayMinigameHUD(p18, p19) -- line: 153
    -- upvalues: default (copy), src2 (copy), Players (copy), MinigameTeamScoreHud (copy), t1 (copy)
    p18:hideMinigameHUD()

    local v6 = t1[p19.type] or src2.createElement(MinigameTeamScoreHud, {
        Minigame = p19
    })
    local v7 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v7 then
        default.Warn("MinigameController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    p18.hudTree = src2.mount(v6, v7)
end

function self.hideMinigameHUD(p20) -- line: 167
    -- upvalues: src2 (copy)
    if not p20.hudTree then
        return nil
    end

    src2.unmount(p20.hudTree)
    p20.hudTree = nil
end

function self.hideMinigameInfo(p21) -- line: 174
    -- upvalues: src2 (copy)
    if not p21.infoTree then
        return nil
    end

    src2.unmount(p21.infoTree)
    p21.infoTree = nil
end

KnitClient.CreateController(self.new())

return nil

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local SkyboxId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "skybox", "skybox-util").SkyboxId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local _ = {
    Color3.fromRGB(20, 232, 30),
    Color3.fromRGB(0, 234, 141),
    Color3.fromRGB(1, 126, 213),
    Color3.fromRGB(181, 61, 255),
    Color3.fromRGB(141, 0, 196)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "AuroraWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.SNOWBOARDER)
    p1.Name = "AuroraWinEffectController"
    p1.active = true
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: WinEffect (copy)
    WinEffect.KnitStart(p2)
end

function self.onWin(p3, p4) -- line: 41
    -- upvalues: CollectionService (copy), Players (copy)
    if p4 == Players.LocalPlayer then
        p3:applyEnvironment()
    end

    local v3

    for v4, v5 in (CollectionService:GetTagged("SnowboardClone")) do
        local _ = v4 - 1

        if v5.Name == p4.Name == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    if v3 then
        p3:applyCharacterEffects(v3)
    end
end

function self.applyEnvironment(p5) -- line: 63
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), SkyboxId (copy), GameSound (copy)
    KnitClient.Controllers.SkyboxController:setSkybox(SkyboxId.NorthernLights)
    KnitClient.Controllers.SnowWeatherParticleController:enable(1)
    KnitClient.Controllers.BackgroundMusicController:stopMusic()
    KnitClient.Controllers.GameMusicController:disableAutoplayer()
    AudioManager:playAudio(GameSound.CHRISTMAS_MUSIC, {
        looped = true,
        category = AudioCategory.COSMETICS
    })
    p5:spawnAurora()
end

function self.applyCharacterEffects(_, p7) -- line: 78
    -- upvalues: ReplicatedStorage (copy)
    ReplicatedStorage.Assets.Effects.AuroraBlast.aurora:Clone().Parent = p7
end

function self.spawnAurora(p8) -- line: 82
    -- upvalues: KnitClient (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy)
    local v6 = Random.new()
    local clone = ReplicatedStorage.Assets.Effects.AuroraBorealis:Clone()
    local v7 = KnitClient.Controllers.MapController:getCFrame("center"):expect()

    if not v7 then
        return nil
    end

    local Position = v7.Position
    local v10 = Vector3.new(v6:NextNumber(-75, 75), v6:NextNumber(30, 125), v6:NextNumber(-75, 75))

    clone:PivotTo(CFrame.new(Position + v10) * CFrame.Angles(0, v6:NextNumber(-180, 180), 0))
    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v11(p9) -- line: 99
        -- upvalues: p8 (copy), v6 (copy), Linear (copy), default (copy)
        if not p9:IsA("Beam") then
            return nil
        end

        task.spawn(function() -- line: 117
            -- upvalues: p9 (copy), p8 (copy), v6 (copy), Linear (copy), default (copy)
            while p8.active do
                local v12 = default(5, Linear, function(p10) -- line: 104
                    -- upvalues: p9 (copy)
                    p9.CurveSize0 = p10
                end, p9.CurveSize0, v6:NextNumber(400, 600))

                v12:Play()
                v12:Wait()
                task.wait(3)
            end
        end)
        task.spawn(function() -- line: 123
            -- upvalues: p9 (copy), p8 (copy), v6 (copy), Linear (copy), default (copy)
            while p8.active do
                local v13 = default(5, Linear, function(p11) -- line: 111
                    -- upvalues: p9 (copy)
                    p9.CurveSize1 = p11
                end, p9.CurveSize1, v6:NextNumber(150, 350))

                v13:Play()
                v13:Wait()
                task.wait(3)
            end
        end)
    end

    for v14, v15 in Descendants do
        v11(v15, v14 - 1, Descendants)
    end

    return clone
end

KnitClient.CreateController(self.new())

return nil

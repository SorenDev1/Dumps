-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local WIND_DIRECTION = RuntimeLib.import(script, script.Parent, "ambience-settings").WIND_DIRECTION
local NumberSequenceBuilder = RuntimeLib.import(script, script.Parent, "number-sequence-builder").NumberSequenceBuilder
local Folder = Instance.new("Folder")

Folder.Name = "WindTrailAmbientEffects"
Folder.Parent = Workspace

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "WindLineEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WindLineEffectController"
end

function self.KnitStart(_) -- line: 38
    -- upvalues: ConfigType (copy), getConfig (copy)
    if getConfig(ConfigType.ForceLobbyServer) then
        return
    end

    return nil
end

function self.followPath(_, p4, p5) -- line: 60
    -- upvalues: TweenService (copy)
    local n1 = 0
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if n1 < #p5 then
            local v5 = math.pow((n1 / #p5 - 0.5) * 4, 2) * 0.05 + 0.05
            local v6 = p5[n1 + 1]
            local v7 = TweenService:Create(p4, TweenInfo.new(v5, Enum.EasingStyle.Linear), {
                Position = v6
            })

            v7:Play()
            v7.Completed:Wait()
            continue
        end

        break
    end
end

function self.spawnWindParticle(p6) -- line: 83
    -- upvalues: RuntimeLib (copy), make (copy), Players (copy), WIND_DIRECTION (copy), NumberSequenceBuilder (copy), Folder (copy)
    RuntimeLib.Promise.defer(function() -- line: 84
        -- upvalues: p6 (copy), RuntimeLib (copy), make (copy), Players (copy), WIND_DIRECTION (copy), NumberSequenceBuilder (copy), Folder (copy)
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            LocalPlayer = LocalPlayer.Character

            if LocalPlayer ~= nil then
                LocalPlayer = LocalPlayer.PrimaryPart

                if LocalPlayer ~= nil then
                    LocalPlayer = LocalPlayer.Position
                end
            end
        end

        if not LocalPlayer then
            return nil
        end

        local v8 = math.random() * 2 * 3.141592653589793
        local v9 = math.random() * 15 + 30
        local v12 = Vector3.new((15 + math.random() * 30) * math.cos(v8), v9, (15 + math.random() * 30) * math.sin(v8))
        local Unit = (WIND_DIRECTION + Vector3.new(0.1, 0.1, 0.075) * (math.random() * 2 - 1)).Unit
        local v14 = v12 + LocalPlayer + Unit * 52.5
        local v15 = v14 + Unit * 105
        local t4 = {}
        local n2 = 0
        local v16 = false

        while true do
            if v16 then
                n2 += 0.05
            else
                v16 = true
            end

            if n2 < 1 then
                local v17 = CFrame.new(v14, v15)
                local v19 = math.sin(n2 * 3.141592653589793 * 2)

                table.insert(t4, (v17 * CFrame.new(0, v19 * 2, n2 * (v14 - v15).Magnitude)).Position)
                continue
            end

            break
        end

        local v20 = make("Part", {
            Name = "Wind",
            Anchored = true,
            CanCollide = false,
            Transparency = 1,
            Position = v14,
            Parent = Folder
        })
        local Attachment = Instance.new("Attachment", v20)
        local Attachment2 = Instance.new("Attachment", v20)

        Attachment2.CFrame += Vector3.new(0, 0.5, 0)
        make("Trail", {
            FaceCamera = true,
            LightInfluence = 0.3,
            Lifetime = 0.65,
            Transparency = NumberSequenceBuilder.new():addKeypoint(0, 0.85):build(),
            WidthScale = NumberSequenceBuilder.new():addKeypoint(0, 0.2):addKeypoint(0.5, 1):addKeypoint(1, 0.2):build(),
            Attachment0 = Attachment,
            Attachment1 = Attachment2,
            Parent = v20
        })
        RuntimeLib.Promise.defer(function() -- line: 157
            -- upvalues: t4 (copy), v20 (copy), p6 (copy)
            p6:followPath(v20, t4)
            task.wait(0.65)
            v20:Destroy()
        end)
    end)
end

return {
    WindLineEffectController = KnitClient.CreateController(self.new())
}

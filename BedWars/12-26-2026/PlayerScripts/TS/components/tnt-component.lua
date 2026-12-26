-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ImageId, AudioManager = out.AudioCategory, out.ImageId, out.AudioManager
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "attribute-config")
local Attribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute
local timeUntilExplosion = Attribute.new("timeUntilExplosion", t.optional(t.number))
local growDuration = Attribute.new("growDuration", t.optional(t.number))
local flashColor = Attribute.new("flashColor", t.optional(t.Color3))
local flashInterval = Attribute.new("flashInterval", t.optional(t.number))
local hissSound = Attribute.new("hissSound", t.optional(t.string))
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "TntComponent"
    end
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 30
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), ImageId (copy), AudioManager (copy), make (copy), GameSound (copy), v1 (copy), timeUntilExplosion (copy), growDuration (copy), flashColor (copy), flashInterval (copy), hissSound (copy)
    p1.config = v1.new(p2, { timeUntilExplosion, growDuration, flashColor, flashInterval, hissSound })

    local timeUntilExplosion2 = p1.config.Values.timeUntilExplosion

    if timeUntilExplosion2 == nil then
        timeUntilExplosion2 = 3
    end

    local t4 = {
        timeUntilExplosion = timeUntilExplosion2
    }
    local growDuration2 = p1.config.Values.growDuration

    t4.growDuration = if growDuration2 == nil then 3 else growDuration2
    t4.flashColor = p1.config.Values.flashColor or Color3.fromRGB(255, 255, 255)

    local flashInterval2 = p1.config.Values.flashInterval

    t4.flashInterval = if flashInterval2 == nil then 0.25 else flashInterval2

    local hissSound2 = p1.config.Values.hissSound

    t4.hissSound = if hissSound2 == nil then GameSound.TNT_HISS_1 else hissSound2
    p1.config.Values = t4

    local hissSound3 = p1.config.Values.hissSound

    if hissSound3 ~= "" and hissSound3 then
        AudioManager:playAudio(p1.config.Values.hissSound, {
            rollOffMaxDistance = 220,
            position = p2.Position,
            category = AudioCategory.GAMEPLAY
        })
    end

    for _, v4 in Enum.NormalId:GetEnumItems() do
        if not p2:WaitForChild(v4.Name, 2) then
            if p2.Parent == nil then
                return nil
            end

            default.Warn("TntComponent: \"" .. v4.Name .. "\" did not appear under " .. p2:GetFullName())
        end
    end

    for _, child in p2:GetChildren() do
        if child:IsA("BasePart") then
            make("Texture", {
                Parent = child,
                Face = Enum.NormalId.Bottom,
                Texture = ImageId.PIXEL,
                Color3 = p1.config.Values.flashColor
            })
        end
    end

    local t5 = {}

    local function handleChild(p3) -- line: 109
        -- upvalues: t5 (copy)
        if not p3:IsA("Texture") then
            return
        end

        t5[p3.Face] = p3.Texture
    end

    for v5, child in (p2:GetChildren()) do
        local _ = v5 - 1

        if child:IsA("Texture") then
            t5[child.Face] = child.Texture
        end
    end

    p2.ChildAdded:Connect(handleChild)
    RuntimeLib.Promise.defer(function() -- line: 125
        -- upvalues: p1 (copy), p2 (copy)
        local v6 = false

        while true do
            local v7 = task.wait(p1.config.Values.flashInterval)

            if v7 ~= 0 and v7 == v7 then
                v7 = v7 and p2.Parent ~= nil
            end

            if v7 ~= 0 and v7 == v7 and v7 then
                v6 = not v6

                for v9, descendant in (p2:GetDescendants()) do
                    local _ = v9 - 1

                    if descendant:IsA("Texture") then
                        if v6 then
                            descendant.Transparency = 0
                        else
                            descendant.Transparency = 1
                        end
                    end
                end

                continue
            end

            break
        end
    end)
end

function self.Destroy(_) -- line: 152
end

self.Tag = "tnt"

return self

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchCharacterAnimation = out.GameQueryUtil, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "PushUpGlassesEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PushUpGlassesEmoteController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: GameQueryUtil (copy), WatchCharacterAnimation (copy), KnitClient (copy), make (copy), ReplicatedStorage (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local PUSH_UP_GLASSSES = EmoteType.PUSH_UP_GLASSSES
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 43
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 49
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 53
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 56
        -- upvalues: GameQueryUtil (copy), WatchCharacterAnimation (copy), make (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        local Children = p6:GetChildren()

        local function v5(p9) -- line: 59
            -- upvalues: p8 (copy)
            if not p9:IsA("Accessory") then
                return nil
            end

            local Handle = p9:FindFirstChild("Handle")

            if Handle ~= nil then
                Handle = Handle:FindFirstChild("FaceFrontAttachment")
            end

            if not Handle then
                return nil
            end

            local Descendants = p9:GetDescendants()

            local function v6(p10) -- line: 72
                if p10:IsA("BasePart") then
                    p10.Transparency = 1
                end
            end

            for v7, v8 in Descendants do
                local _ = v7 - 1

                if v8:IsA("BasePart") then
                    v8.Transparency = 1
                end
            end

            p8:GiveTask(function() -- line: 80
                -- upvalues: p9 (copy)
                local Descendants = p9:GetDescendants()

                local function v9(p11) -- line: 82
                    if p11:IsA("BasePart") then
                        p11.Transparency = 0
                    end
                end

                for v10, v11 in Descendants do
                    local _ = v10 - 1

                    if v11:IsA("BasePart") then
                        v11.Transparency = 0
                    end
                end
            end)
        end

        for v12, v13 in Children do
            v5(v13, v12 - 1, Children)
        end

        local clone = ReplicatedStorage.Assets.Misc.AnimeGlasses:Clone()

        clone.Parent = p6

        local Descendants = clone:GetDescendants()

        local function v14(p12) -- line: 99
            -- upvalues: GameQueryUtil (copy)
            if p12:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(p12, true)
            end
        end

        for v15, v16 in Descendants do
            local _ = v15 - 1

            if v16:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v16, true)
            end
        end

        p8:GiveTask(function() -- line: 107
            -- upvalues: clone (copy)
            if clone ~= nil then
                clone:Destroy()
            end
        end)
        WeldUtil:weldCharacterAccessories(p6)
        p8:GiveTask((WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.PUSH_UP_GLASSES) }, function(p13, p14) -- line: 116
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (copy), make (copy), GameSound (copy), EffectUtil (copy)
            if p13.UserId ~= p5 then
                return nil
            end

            p8:GiveTask(if p14 == nil then p14 else p14:GetMarkerReachedSignal("PushUp"):Connect(function() -- line: 124
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (copy), make (copy), GameSound (copy), EffectUtil (copy)
                local LeftGlass, RightGlass = clone.Handle.LeftGlass, clone.Handle.RightGlass
                local Color, Material = LeftGlass.Color, LeftGlass.Material

                LeftGlass.Color = Color3.fromRGB(255, 255, 255)
                LeftGlass.Material = Enum.Material.Neon
                RightGlass.Color = Color3.fromRGB(255, 255, 255)
                RightGlass.Material = Enum.Material.Neon

                local v18 = make("PointLight", {
                    Brightness = 3,
                    Range = 10,
                    Color = Color3.fromRGB(255, 255, 255),
                    Parent = clone
                })

                p8:GiveTask(v18)
                EffectUtil:playEffects({
                    clone.Handle.ShineAttachment
                }, nil)
                p8:GiveTask((p4:playAudio(GameSound.EPIC_SHINE, p5, {
                    rollOffMaxDistance = 55,
                    volumeMultiplier = 1.1,
                    position = p6:GetPivot().Position
                })))
                task.delay(0.4, function() -- line: 150
                    -- upvalues: LeftGlass (copy), RightGlass (copy), Color (copy), Material (copy), v18 (copy)
                    LeftGlass.Color = Color
                    LeftGlass.Material = Material
                    RightGlass.Color = Color
                    RightGlass.Material = Material
                    v18:Destroy()
                end)
            end))
        end)))
    end

    function self.onDisable(_, _, _, _) -- line: 163
    end

    EmoteHandlerController:registerHandler(PUSH_UP_GLASSSES, self)
end

KnitClient.CreateController(self.new())

return nil

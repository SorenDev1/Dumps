-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "WebbedUpKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 31
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 35
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), BedwarsImageId (copy), GameSound (copy), WeldUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.HumanoidRootPart.CanTouch = false
    clone.HumanoidRootPart.CFrame = p6
    clone.Parent = Workspace
    v3:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)

    local Descendants = clone:GetDescendants()

    local function v4(p7) -- line: 48
        if p7:IsA("GuiObject") or p7:IsA("UIStroke") or p7:IsA("Decal") then
            p7.Transparency = 1
        elseif p7.Name == "_DamageHighlight_" then
            p7:Destroy()
        end
    end

    for v5, v6 in Descendants do
        v4(v6, v5 - 1, Descendants)
    end

    local clone2 = ReplicatedStorage.Assets.Effects.WebEffectFolder:Clone()

    v3:GiveTask(clone2)

    local v7 = make("Attachment", {
        Name = "WebRootAttachment",
        Parent = clone.HumanoidRootPart,
        CFrame = CFrame.new((Vector3.new(0, 30, 0)))
    })
    local v8 = make("Attachment", {
        Parent = clone.HumanoidRootPart,
        CFrame = CFrame.new((Vector3.new(0, 30, 0)))
    })

    v3:GiveTask((make("Beam", {
        FaceCamera = true,
        TextureSpeed = 0.5,
        Parent = clone.HumanoidRootPart,
        Attachment0 = v7,
        Attachment1 = v8,
        Texture = BedwarsImageId.WEB_FLAT,
        TextureMode = Enum.TextureMode.Stretch,
        Transparency = NumberSequence.new(0)
    })))

    local v9 = TweenService:Create(v7, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
        WorldCFrame = clone.HumanoidRootPart.CFrame
    })
    local v10 = TweenService:Create(clone.HumanoidRootPart, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
        Transparency = 1,
        CFrame = v8.WorldCFrame
    })

    v3:GiveTask(v9)
    v3:GiveTask(v10)

    local v11 = RuntimeLib.Promise.delay(0.5):andThen(function() -- line: 96
        -- upvalues: p6 (copy), v3 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
        v3:GiveTask(AudioManager:playAudio(GameSound.SPIDER_WEB, {
            position = p6.Position,
            category = AudioCategory.COSMETICS
        }))
    end)

    v3:GiveTask(function() -- line: 103
        -- upvalues: v11 (copy)
        return v11:cancel()
    end)
    v9:Play()
    v9.Completed:Once(function() -- line: 107
        -- upvalues: clone (copy), clone2 (copy), v10 (copy), WeldUtil (copy)
        WeldUtil:weldCharacterAccessories(clone, clone2)
        clone.HumanoidRootPart.Anchored = false
        v10:Play()
    end)
    v10.Completed:Once(function() -- line: 114
        -- upvalues: v3 (copy)
        return v3:DoCleaning()
    end)
    task.delay(1.8, function() -- line: 117
        -- upvalues: v3 (copy)
        return v3:DoCleaning()
    end)

    return v3
end

return self

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local ClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent, "handlers", "client-status-effect-handler").ClientStatusEffectHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "SpiritGardenerBuffsStatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpiritGardenerBuffsStatusEffectController"
    p1.highlightFlowerMap = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), BedwarsKitSkinMeta (copy), default2 (copy), GameSound (copy), StatusEffectType (copy), WeldUtil (copy), ClientStatusEffectHandler (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("SpiritGardenerFlowerHighlight"):Connect(function(p3) -- line: 44
        -- upvalues: p2 (copy)
        if p3.removeHighlight then
            local v3 = p2.highlightFlowerMap[p3.flower]

            if v3 ~= nil then
                v3:DoCleaning()
            end

            p2.highlightFlowerMap[p3.flower] = nil
        else
            local v4 = p2:highlightFlower(p3.flower)

            p2.highlightFlowerMap[p3.flower] = v4
        end
    end)

    local StatusEffectController = KnitClient.Controllers.StatusEffectController
    local SPIRIT_GARDENER_SOULVINE_BUFF = StatusEffectType.SPIRIT_GARDENER_SOULVINE_BUFF
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 68
            return "Anonymous"
        end,
        __index = ClientStatusEffectHandler
    })

    self.__index = self

    function self.new(...) -- line: 74
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p4, ...) -- line: 78
        -- upvalues: ClientStatusEffectHandler (copy)
        ClientStatusEffectHandler.constructor(p4, ...)
    end

    function self.onApply(p5, p6, _) -- line: 81
        -- upvalues: AudioManager (copy), KnitClient (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy), GameSound (copy), WeldUtil (copy)
        if p6.PrimaryPart == nil then
            return nil
        end

        local v7 = p6 == Players.LocalPlayer.Character
        local grove = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p6)].grove
        local clone = if grove then grove.buffEffect:Clone() else ReplicatedStorage.Assets.Effects.SoulvineBuffEffect:Clone()

        if not p6 then
            return nil
        end

        local Descendants = clone:GetDescendants()

        local function v9(p8) -- line: 99
            -- upvalues: CollectionService (copy)
            if p8:IsA("ParticleEmitter") then
                p8:SetAttribute("FirstPersonVisible", false)
                CollectionService:AddTag(p8, "FirstPersonHidden")
            end

            if p8:IsA("Beam") then
                p8:SetAttribute("FirstPersonVisible", false)
                CollectionService:AddTag(p8, "FirstPersonHidden")
            end
        end

        for v10, v11 in Descendants do
            v9(v11, v10 - 1, Descendants)
        end

        clone.Parent = Workspace
        clone.Massless = true
        clone.CFrame = p6.HumanoidRootPart.CFrame

        local v12 = WeldUtil:weldParts(p6.HumanoidRootPart, clone)
        local SPIRIT_GARDENER_BUFF_APPLIED = GameSound.SPIRIT_GARDENER_BUFF_APPLIED
        local t7 = {}

        if v7 then
            t7.position = nil
            t7.parent = nil
        else
            t7.position = p6.PrimaryPart.Position
            t7.parent = p6.PrimaryPart
        end

        local v13 = AudioManager:playAudio(SPIRIT_GARDENER_BUFF_APPLIED, t7)

        p5.maid:GiveTask(function() -- line: 120
            -- upvalues: clone (copy), v12 (copy), v13 (copy)
            if v13 ~= nil then
                v13:Stop()
            end

            if clone ~= nil then
                clone:Destroy()
            end

            if v12 ~= nil then
                v12:Destroy()
            end
        end)
    end

    function self.onRemove(_, _, _) -- line: 135
    end

    StatusEffectController:setHandler(SPIRIT_GARDENER_SOULVINE_BUFF, self)

    local StatusEffectController2 = KnitClient.Controllers.StatusEffectController
    local SPIRIT_GARDENER_TEARBLOOM_BUFF = StatusEffectType.SPIRIT_GARDENER_TEARBLOOM_BUFF
    local self2 = setmetatable({}, {
        __tostring = function() -- __tostring | line: 145
            return "Anonymous"
        end,
        __index = ClientStatusEffectHandler
    })

    self2.__index = self2

    function self2.new(...) -- line: 151
        -- upvalues: self2 (copy)
        local self = setmetatable({}, self2)

        return self:constructor(...) or self
    end

    function self2.constructor(p12, ...) -- line: 155
        -- upvalues: ClientStatusEffectHandler (copy)
        ClientStatusEffectHandler.constructor(p12, ...)
    end

    function self2.onApply(p13, p14, _) -- line: 158
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy), GameSound (copy), WeldUtil (copy)
        if p14.PrimaryPart == nil then
            return nil
        end

        local v16 = p14 == Players.LocalPlayer.Character
        local clone = ReplicatedStorage.Assets.Effects.TearbloomBuffEffect:Clone()

        if not p14 then
            return nil
        end

        local Descendants = clone:GetDescendants()

        local function v17(p16) -- line: 169
            -- upvalues: CollectionService (copy)
            if p16:IsA("ParticleEmitter") then
                p16:SetAttribute("FirstPersonVisible", false)
                CollectionService:AddTag(p16, "FirstPersonHidden")
            end

            if p16:IsA("Beam") then
                p16:SetAttribute("FirstPersonVisible", false)
                CollectionService:AddTag(p16, "FirstPersonHidden")
            end
        end

        for v18, v19 in Descendants do
            v17(v19, v18 - 1, Descendants)
        end

        clone.Parent = Workspace
        clone.Massless = true
        clone.CFrame = p14.HumanoidRootPart.CFrame

        local v20 = WeldUtil:weldParts(p14.HumanoidRootPart, clone)
        local SPIRIT_GARDENER_BUFF_APPLIED = GameSound.SPIRIT_GARDENER_BUFF_APPLIED
        local grove = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p14)].grove

        if grove then
            SPIRIT_GARDENER_BUFF_APPLIED = grove.buffAppliedSound
        end

        local t11 = {}

        if v16 then
            t11.position = nil
            t11.parent = nil
        else
            t11.position = p14.PrimaryPart.Position
            t11.parent = p14.PrimaryPart
        end

        t11.category = AudioCategory.EFFECTS

        local v22 = AudioManager:playAudio(SPIRIT_GARDENER_BUFF_APPLIED, t11)

        p13.maid:GiveTask(function() -- line: 197
            -- upvalues: clone (copy), v20 (copy), v22 (copy)
            if v22 ~= nil then
                v22:Stop()
            end

            clone:Destroy()

            if v20 ~= nil then
                v20:Destroy()
            end
        end)
    end

    function self2.onRemove(_, _, _) -- line: 209
    end

    StatusEffectController2:setHandler(SPIRIT_GARDENER_TEARBLOOM_BUFF, self2)
end

function self.highlightFlower(_, p21) -- line: 214
    -- upvalues: default (copy), Maid (copy), make (copy), TweenService (copy)
    local CurrentStage = p21:GetAttribute("CurrentStage")
    local v23 = Maid.new()
    local v24

    if CurrentStage == 2 then
        local v25 = p21:WaitForChild("stage_2", 3)

        if not v25 then
            default.Warn("SpiritGardenerBuffsStatusEffectController: \"stage_2\" did not appear under " .. p21:GetFullName())

            return v23
        end

        v24 = v25:WaitForChild("MainPart", 3)

        if not v24 then
            default.Warn("SpiritGardenerBuffsStatusEffectController: \"MainPart\" did not appear under " .. v25:GetFullName())

            return v23
        end
    end

    if CurrentStage == 3 then
        local v26 = p21:WaitForChild("stage_3", 3)

        if not v26 then
            default.Warn("SpiritGardenerBuffsStatusEffectController: \"stage_3\" did not appear under " .. p21:GetFullName())

            return v23
        end

        v24 = v26:WaitForChild("MainPart", 3)

        if not v24 then
            default.Warn("SpiritGardenerBuffsStatusEffectController: \"MainPart\" did not appear under " .. v26:GetFullName())

            return v23
        end
    end

    local v27 = make("Highlight", {
        Name = "SpiritGardenerFlowerHighlight",
        FillTransparency = 0.9,
        OutlineTransparency = 1,
        FillColor = Color3.fromRGB(164, 7, 255),
        OutlineColor = Color3.fromRGB(33, 207, 255),
        Parent = v24,
        DepthMode = Enum.HighlightDepthMode.Occluded
    })

    TweenService:Create(v27, TweenInfo.new(1), {
        OutlineTransparency = 0.4
    }):Play()

    local connection = p21:GetAttributeChangedSignal("CurrentStage"):Connect(function() -- line: 254
        -- upvalues: p21 (copy), v27 (copy), default (copy)
        if p21:GetAttribute("CurrentStage") == 2 then
            local v28 = p21:WaitForChild("stage_2", 3)

            if not v28 then
                default.Warn("SpiritGardenerBuffsStatusEffectController: \"stage_2\" did not appear under " .. p21:GetFullName())

                return nil
            end

            local v29 = v28:WaitForChild("MainPart", 5)

            if not v29 then
                default.Warn("SpiritGardenerBuffsStatusEffectController: \"MainPart\" did not appear under " .. v28:GetFullName())

                return nil
            end

            v27.Parent = v29
        end

        if p21:GetAttribute("CurrentStage") ~= 3 then
            return
        end

        local v30 = p21:WaitForChild("stage_3", 3)

        if not v30 then
            default.Warn("SpiritGardenerBuffsStatusEffectController: \"stage_3\" did not appear under " .. p21:GetFullName())

            return nil
        end

        local v31 = v30:WaitForChild("MainPart", 5)

        if not v31 then
            default.Warn("SpiritGardenerBuffsStatusEffectController: \"MainPart\" did not appear under " .. v30:GetFullName())

            return nil
        end

        v27.Parent = v31
    end)

    v23:GiveTask(function() -- line: 282
        -- upvalues: v27 (copy), connection (copy), TweenService (copy)
        local v32 = TweenService:Create(v27, TweenInfo.new(1), {
            OutlineTransparency = 1
        })

        v32:Play()
        v32.Completed:Connect(function() -- line: 287
            -- upvalues: v27 (copy)
            v27:Destroy()
        end)
        connection:Disconnect()
    end)

    return v23
end

KnitClient.CreateController(self.new())

return nil

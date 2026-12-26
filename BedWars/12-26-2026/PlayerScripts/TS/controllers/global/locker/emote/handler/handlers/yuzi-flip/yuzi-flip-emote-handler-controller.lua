-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutExpo
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "YuziFlipEmoteHandlerController"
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
    p1.Name = "YuziFlipEmoteHandlerController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: default (copy), KnitClient (copy), OutExpo (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), EmoteType (copy), AccessoryUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local YUZI_FLIP = EmoteType.YUZI_FLIP
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 46
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 52
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 56
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, p6, _, p8) -- line: 59
        -- upvalues: default (copy), OutExpo (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), AccessoryUtil (copy), WeldUtil (copy)
        if not p6.PrimaryPart then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p5)

        local function v5(p9, p10) -- line: 64
            -- upvalues: OutExpo (copy), default2 (copy)
            for v6, descendant in (p9:GetDescendants()) do
                local _ = v6 - 1

                if descendant:IsA("BasePart") then
                    default2(0.35, OutExpo, function(p11) -- line: 68
                        -- upvalues: descendant (copy)
                        descendant.LocalTransparencyModifier = p11
                    end, 1 - p10, p10):Play()
                end
            end
        end

        local clone = ReplicatedStorage.Assets.Misc.emerald_dao_back:Clone()

        AccessoryUtil:addAccessory(p6, clone)
        p8:GiveTask(clone)

        local v7 = ReplicatedStorage:WaitForChild("Items", 10)

        if not v7 then
            default.Warn("[YuziFlipEmoteHandlerController] Missing ReplicatedStorage.Items")

            return nil
        end

        local v8 = v7:WaitForChild(ItemType.EMERALD_DAO, 3)

        if not v8 then
            default.Warn("[YuziFlipEmoteHandlerController] Missing item " .. ItemType.EMERALD_DAO)

            return nil
        end

        local clone2 = v8:Clone()

        p8:GiveTask(clone2)
        WeldUtil:weldCharacterAccessories(p6)

        local v9 = p6:WaitForChild("Humanoid", 5)

        if v9 then
            local v10 = v9:WaitForChild("Animator", 5)

            if v10 then
                local track = v10:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.FRONT_FLIP))

                track:Play()
                p8:GiveTask(track:GetMarkerReachedSignal("sword1"):Connect(function() -- line: 111
                    -- upvalues: p6 (copy), v5 (copy), clone (copy), clone2 (copy), AccessoryUtil (copy), WeldUtil (copy)
                    v5(clone, 1)
                    AccessoryUtil:addAccessory(p6, clone2)
                    WeldUtil:weldCharacterAccessories(p6)
                    v5(clone2, 0)
                end))
                p8:GiveTask(track:GetMarkerReachedSignal("sword2"):Connect(function() -- line: 117
                    -- upvalues: v5 (copy), clone (copy), clone2 (copy)
                    v5(clone, 0)
                    v5(clone2, 1)
                    task.spawn(function() -- line: 120
                        -- upvalues: v5 (copy), clone (copy), clone2 (copy)
                        task.wait(0.35)
                        clone2:Destroy()
                        task.wait(1)
                        v5(clone, 1)
                        task.wait(0.35)
                        clone:Destroy()
                    end)
                end))
                p8:GiveTask(function() -- line: 129
                    -- upvalues: track (copy)
                    track:Stop()
                    track:Destroy()
                end)

                return
            end

            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                return nil
            end

            default.Warn("[YuziFlipEmoteHandlerController] Missing Animator for user " .. tostring(p5))
        else
            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                return nil
            end

            default.Warn("[YuziFlipEmoteHandlerController] Missing Humanoid for user " .. tostring(p5))
        end

        return nil
    end

    function self.onDisable(_, _, _, _) -- line: 134
    end

    EmoteHandlerController:registerHandler(YUZI_FLIP, self)
end

KnitClient.CreateController(self.new())

return nil

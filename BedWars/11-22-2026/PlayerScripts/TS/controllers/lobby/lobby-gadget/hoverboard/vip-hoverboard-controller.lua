-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "VipHoverboardController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VipHoverboardController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.mountHoverboard(p3, p4) -- line: 34
    -- upvalues: AnimationUtil (copy), Maid (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), WeldUtil (copy)
    local v3 = Maid.new()
    local v4 = p3:getHoverboardModel()

    v4.Parent = Workspace
    v3:GiveTask(v4)

    local HumanoidRootPart, Humanoid = p4.HumanoidRootPart, p4.Humanoid
    local v5 = 0.5 * HumanoidRootPart.Size.Y + Humanoid.HipHeight
    local _CFrame = HumanoidRootPart.CFrame
    local v6 = CFrame.new(0, -v5 + 2, 0)
    local v7 = CFrame.Angles(0, 3.141592653589793, 0)

    v4.CFrame = _CFrame * v6 * v7
    HumanoidRootPart.CFrame *= CFrame.new(0, 2, 0)
    WeldUtil:weldParts(HumanoidRootPart, v4)

    local v8 = v4:WaitForChild("viphoverboard", 3)

    if v8 then
        AnimationUtil:playAnimation(v8, GameAnimationUtil:getAssetId(AnimationType.HOVERBOARD_IDLE))
    end

    local v9 = AnimationUtil:playAnimation(p4, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_IDLE))

    v3:GiveTask(function() -- line: 55
        -- upvalues: v9 (copy)
        local v10 = v9

        if v9 ~= nil then
            v10 = v9:Stop()
        end

        return v10
    end)

    return v3
end

function self.getHoverboardModel(_) -- line: 64
    -- upvalues: ReplicatedStorage (copy)
    return (ReplicatedStorage.Assets.Misc.VipHoverboard:Clone())
end

KnitClient.CreateController(self.new())

return nil

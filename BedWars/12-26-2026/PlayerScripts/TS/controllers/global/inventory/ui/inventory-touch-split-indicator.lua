-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ImageId
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local GuiService, Players, TweenService, Workspace = services.GuiService, services.Players, services.TweenService, services.Workspace
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "InventoryTouchSplitIndicator"
    end
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: Maid (copy)
    p1.maid = Maid.new()
    p1.version = 0
    p1.gradients = {}
    p1.progressImages = {}
    p1.tweens = {}
    p1.completed = false
end

function self.start(p2, p3, p4) -- line: 31
    -- upvalues: ImageId (copy), GuiService (copy), Players (copy), TweenService (copy), Workspace (copy), Theme (copy)
    p2:destroy()

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    p2.completed = false

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "InventoryTouchSplitIndicator"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 10001
    p2.maid:GiveTask(ScreenGui)

    local v3 = p3 + GuiService:GetGuiInset()
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.ViewportSize
    end

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "HoldRing"
    ImageLabel.Size = UDim2.fromOffset(70, 70)
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)

    local fromOffset = UDim2.fromOffset
    local v4, v5

    if CurrentCamera then
        v5 = math.clamp(v3.X, 35, (math.max(35, CurrentCamera.X - 35)))
        v4 = math.clamp(v3.Y, 35, (math.max(35, CurrentCamera.Y - 35)))
    else
        v5 = v3.X
        v4 = v3.Y
    end

    ImageLabel.Position = fromOffset(v5, v4)
    ImageLabel.Image = ImageId.CIRCLE_PROGRESS_BAR
    ImageLabel.ImageColor3 = Theme.invBackgroundPrimary
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Active = false
    ImageLabel.Parent = ScreenGui
    p2.ring = ImageLabel

    local v10 = false
    local n1 = 0

    while true do
        if v10 then
            n1 += 1
        else
            v10 = true
        end

        if not (n1 < 2) then
            break
        end

        local Frame = Instance.new("Frame")

        Frame.Size = UDim2.fromScale(0.5, 1)
        Frame.Position = UDim2.fromScale(n1 * 0.5, 0)
        Frame.ClipsDescendants = true
        Frame.BackgroundTransparency = 1
        Frame.Active = false
        Frame.ZIndex = 2
        Frame.Parent = ImageLabel

        local ImageLabel2 = Instance.new("ImageLabel")

        ImageLabel2.Size = UDim2.fromScale(2, 1)
        ImageLabel2.Position = UDim2.fromScale(-n1, 0)
        ImageLabel2.Image = ImageId.CIRCLE_PROGRESS_BAR
        ImageLabel2.ImageColor3 = Theme.textPrimary
        ImageLabel2.BackgroundTransparency = 1
        ImageLabel2.Active = false
        ImageLabel2.ZIndex = 2
        ImageLabel2.Parent = Frame
        table.insert(p2.progressImages, ImageLabel2)

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, n1 == 0 and 1 or 0),
            NumberSequenceKeypoint.new(0.499, n1 == 0 and 1 or 0),
            NumberSequenceKeypoint.new(0.501, n1 == 0 and 0 or 1),
            NumberSequenceKeypoint.new(1, n1 == 0 and 0 or 1)
        })
        UIGradient.Parent = ImageLabel2
        table.insert(p2.gradients, UIGradient)

        local v11 = TweenService:Create(UIGradient, TweenInfo.new(p4 / 2, Enum.EasingStyle.Linear), {
            Rotation = 180
        })

        table.insert(p2.tweens, v11)
        p2.maid:GiveTask(function() -- line: 101
            -- upvalues: v11 (copy)
            return v11:Cancel()
        end)
    end

    local version = p2.version

    p2.maid:GiveTask(p2.tweens[2].Completed:Connect(function(p5) -- line: 107
        -- upvalues: p2 (copy), version (copy)
        if p5 == Enum.PlaybackState.Completed and p2.version == version and not p2.completed then
            p2.tweens[1]:Play()
        end
    end))
    ScreenGui.Parent = PlayerGui
    p2.tweens[2]:Play()
end

function self.complete(p6) -- line: 115
    -- upvalues: Theme (copy)
    local ring = p6.ring

    if ring ~= nil then
        ring = ring.Parent
    end

    if not ring or p6.completed then
        return nil
    end

    p6.completed = true

    for _, v12 in p6.tweens do
        v12:Cancel()
    end

    p6.ring.ImageColor3 = Theme.backgroundSuccess

    for _, v13 in p6.progressImages do
        v13.ImageColor3 = Theme.backgroundSuccess
    end

    for _, v14 in p6.gradients do
        v14.Rotation = 180
    end

    local version = p6.version

    task.delay(0.45, function() -- line: 139
        -- upvalues: p6 (copy), version (copy)
        if p6.version == version then
            p6:destroy()
        end
    end)
end

function self.destroy(p7) -- line: 145
    p7.version += 1
    p7.maid:DoCleaning()
    p7.ring = nil
    p7.gradients = {}
    p7.progressImages = {}
    p7.tweens = {}
end

return {
    InventoryTouchSplitIndicator = self
}

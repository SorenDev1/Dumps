-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local ConstantManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "constant", "constant-manager").ConstantManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutQuad = v1.Linear, v1.OutQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, TweenService, Workspace = services.Debris, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v2 = ConstantManager.registerConstants(script, {
    velX = 5,
    velY = 9,
    velZ = 5,
    gravityDamage = 0.9,
    gravityHeal = 0.98,
    textSize = 28,
    blowUpCompleteDuration = 0.05,
    blowUpDuration = 0.125,
    blowUpSize = 76,
    anchoredDuration = 0.4,
    strokeThickness = 1.5
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "ScytheDamageBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ScytheDamageBlockController"
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: AudioManager (copy), KnitController (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("ScytheBlockDamage"):Connect(function(p3) -- line: 51
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
        local PrimaryPart = p3.target.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        AudioManager:playAudio(GameSound.SCYTHE_SPIRIT_STATE)
        p2:spawnDamageIndicator(PrimaryPart)
    end)
end

function self.spawnDamageIndicator(_, p5, p6) -- line: 64
    -- upvalues: RuntimeLib (copy), Linear (copy), OutQuad (copy), make (copy), Debris (copy), TweenService (copy), Workspace (copy), default (copy), v2 (copy)
    local v5 = (Workspace.CurrentCamera.CFrame.Position - p5).Magnitude > 200

    v5 = v5 and not (if p6 == nil then p6 else p6.infiniteRange)

    if v5 then
        return nil
    end

    local Part = Instance.new("Part")

    Part.Name = "DamageIndicatorPart"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CFrame = CFrame.new(p5)
    Part:SetAttribute("FirstPersonVisible", false)
    Part.Anchored = true
    task.delay(v2.anchoredDuration, function() -- line: 88
        -- upvalues: Part (copy)
        Part.Anchored = false
    end)

    local BodyForce = Instance.new("BodyForce")
    local gravityHeal = v2.gravityHeal

    BodyForce.Force = Vector3.new(0, Part:GetMass() * Workspace.Gravity * gravityHeal, 0)
    BodyForce.Parent = Part
    Part.Velocity = Vector3.new(math.random(-50, 50) / 100 * v2.velX, 0, math.random(-50, 50) / 100 * v2.velZ)

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Size = UDim2.new(5.88, 0, 2.8, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.MaxDistance = (if p6 == nil then p6 else p6.infiniteRange) and 1e999 or 100

    local v9 = make("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Parent = BillboardGui
    })
    local v10, v11

    v11 = if p6 ~= nil then p6.image else p6

    local t4, v12

    if v11 ~= "" and v11 then
        t4 = {
            BackgroundTransparency = 1
        }
        v12 = if p6 ~= nil then p6.image else p6
        t4.Image = v12
        t4.ImageColor3 = p6.imageColor
        t4.Position = UDim2.fromScale(0.25, 0.5)
        t4.AnchorPoint = Vector2.new(0, 0.5)
        t4.Size = UDim2.fromScale(0.25, 1)
        t4.Parent = v9

        local v13 = make("ImageLabel", t4)

        v10 = v13
        make("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = Enum.DominantAxis.Width,
            Parent = v13
        })
    end

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Text = "Miss"
    TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.Font = Enum.Font.GothamBlack
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel.TextSize = 25
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextColor3 = Color3.fromRGB(219, 179, 255)
    TextLabel:SetAttribute("FirstPersonVisible", false)

    local v14 = make("UIStroke", {
        Parent = TextLabel,
        Thickness = v2.strokeThickness,
        Color = Color3.fromRGB(0, 0, 0)
    })

    TextLabel.Parent = v9
    BillboardGui.Parent = Part
    Part.Parent = Workspace
    task.spawn(function() -- line: 163
        -- upvalues: v9 (copy), TextLabel (copy), Linear (copy), default (copy), v2 (copy)
        local TextSize = TextLabel.TextSize
        local TextSize2 = TextSize
        local Size = v9.Size

        local function v15(p7, p8) -- line: 166
            return UDim2.new(p7.X.Scale * p8, p7.X.Offset * p8, p7.Y.Scale * p8, p7.Y.Offset * p8)
        end

        local v16 = v2.blowUpSize / TextSize
        local v17 = default(v2.blowUpDuration, Linear, function(p9) -- line: 170
            -- upvalues: TextSize2 (ref), Size (ref), v16 (copy), v9 (copy), TextLabel (copy), v2 (copy)
            TextLabel.TextSize = TextSize2 * (1 - p9) + p9 * v2.blowUpSize

            local Size2 = Size
            local v18 = 1 - p9
            local v19 = UDim2.new(Size2.X.Scale * v18, Size2.X.Offset * v18, Size2.Y.Scale * v18, Size2.Y.Offset * v18)
            local v20 = p9 * v16

            v9.Size = v19 + UDim2.new(Size2.X.Scale * v20, Size2.X.Offset * v20, Size2.Y.Scale * v20, Size2.Y.Offset * v20)
        end, 0, 1)

        v17:Play()
        v17:Wait()
        TextSize2 = TextLabel.TextSize
        Size = v9.Size

        local v22 = v2.textSize / TextSize2

        default(v2.blowUpCompleteDuration, Linear, function(p10) -- line: 181
            -- upvalues: TextSize2 (ref), Size (ref), v22 (copy), v9 (copy), TextLabel (copy), v2 (copy)
            TextLabel.TextSize = TextSize2 * (1 - p10) + p10 * v2.textSize

            local Size2 = Size
            local v23 = 1 - p10
            local v24 = UDim2.new(Size2.X.Scale * v23, Size2.X.Offset * v23, Size2.Y.Scale * v23, Size2.Y.Offset * v23)
            local v25 = p10 * v22

            v9.Size = v24 + UDim2.new(Size2.X.Scale * v25, Size2.X.Offset * v25, Size2.Y.Scale * v25, Size2.Y.Offset * v25)
        end, 0, 1):Play()
    end)

    local v28 = TweenService:Create(v14, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1
    })

    RuntimeLib.Promise.delay(v2.anchoredDuration + 0.3):andThen(function() -- line: 194
        -- upvalues: v10 (ref), TextLabel (copy), v28 (copy), OutQuad (copy), default (copy)
        default(0.2, OutQuad, function(p11) -- line: 195
            -- upvalues: v10 (ref), TextLabel (copy)
            TextLabel.TextTransparency = p11

            if v10 then
                v10.ImageTransparency = p11
            end
        end, 0, 1)
        v28:Play()
    end)
    Debris:AddItem(Part, 0.5)
end

KnitClient.CreateController(self.new())

return nil

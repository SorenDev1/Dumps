-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstraintType, IndicatorUIType, StringUtil = out.ConstraintType, out.IndicatorUIType, out.StringUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local PingGuiObject = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "ping", "ui", "ping-gui-object").PingGuiObject
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local WinterCrownUiText = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WinterCrownUiText
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "WinterCrownKingPointer"
    end
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 25
    p1.focus = p2
    p1.tuning = p3
    p1.targetTransparency = 0
    p1.transparency = 0
    p1.fadedAt = 0
    p1.locked = false
end

function self.set(p4, p5, p6, p7) -- line: 33
    if p5 == nil then
        p4:clear()

        return nil
    end

    local v3 = p5 .. "|" .. p6 .. "|" .. p7:ToHex()

    if v3 == p4.key and p4.indicator then
        return nil
    end

    p4:clear()
    p4.key = v3
    p4.indicator = p4:create(p5, p6, p7)
end

function self.setTransparency(p8, p9) -- line: 46
    p8.targetTransparency = p9
end

function self.setLocked(p10, p11) -- line: 49
    p10.locked = p11
end

function self.clear(p12) -- line: 52
    local popTween = p12.popTween

    p12.popTween = nil

    if popTween ~= nil then
        popTween:Cancel()
    end

    if popTween ~= nil then
        popTween:Destroy()
    end

    local indicator = p12.indicator

    if indicator ~= nil then
        indicator:Destroy()
    end

    p12.indicator = nil
    p12.parts = nil
    p12.key = nil
end

function self.create(p13, p14, p15, p16) -- line: 71
    -- upvalues: Flamework (copy), ConstraintType (copy), IndicatorUIType (copy), StringUtil (copy), make (copy), PingGuiObject (copy), BedwarsImageId (copy), WinterCrownUiText (copy)
    local v4 = PingGuiObject(p15, p16, {
        disablePlayerAvatar = true
    })

    if p14 == "ground" then
        local PingIcon = v4:FindFirstChild("PingIcon")

        if PingIcon then
            make("UIScale", {
                Name = "WinterCrownPulse",
                Parent = PingIcon
            })
        end

        make("ImageLabel", {
            Name = "WinterCrownLock",
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(p13.tuning.LOCK_POSITION.X, p13.tuning.LOCK_POSITION.Y),
            Size = UDim2.fromScale(p13.tuning.LOCK_SIZE, p13.tuning.LOCK_SIZE),
            Image = BedwarsImageId.LOCK_SOLID,
            ImageColor3 = p13.tuning.LOCK_COLOR,
            Parent = v4
        })
    end

    return Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):addIndicator({
        uiType = IndicatorUIType.Custom,
        uiConfig = {
            distanceRelativeToPlayer = true,
            scaleWithAlpha = false,
            scaleOnFade = false,
            easeOutOnAppoach = false,
            color3 = p16,
            template = v4,
            transparency = function(p17) -- transparency | line: 101
                -- upvalues: p13 (copy)
                return p13:fade(p13:getParts(p17))
            end,
            onEnterAnimation = function(p18) -- onEnterAnimation | line: 108
                -- upvalues: p13 (copy)
                return p13:pop(p18)
            end
        },
        attachTo = p13.focus,
        constraintType = ConstraintType.Constrained,
        onUpdateProperties = function(p19, _, _, p22) -- onUpdateProperties | line: 114
            -- upvalues: p13 (copy), StringUtil (copy), WinterCrownUiText (copy)
            local parts = p13.parts

            if not parts then
                local Container = p22:FindFirstChild("Container")

                if if Container == nil then Container else Container:IsA("GuiObject") then
                    p13:getParts(Container)
                end

                return nil
            end

            if parts.distance then
                local v6 = StringUtil.roundNumber(p19 / p13.tuning.STUDS_PER_METER, 0)

                parts.distance.Text = string.format(WinterCrownUiText.POINTER_DISTANCE_FORMAT, v6)
            end

            if parts.pulse then
                local v7 = os.clock() / math.max(p13.tuning.GROUND_PULSE_PERIOD, 0.01) * 2 * 3.141592653589793

                parts.pulse.Scale = 1 + math.sin(v7) * p13.tuning.GROUND_PULSE_SCALE
            end

            if parts.lock then
                parts.lock.Visible = p13.locked
            end
        end
    })
end

function self.fade(p23, p24) -- line: 141
    local elapsed = os.clock()
    local v9 = (elapsed - p23.fadedAt) / math.max(p23.tuning.FADE_TIME, 0.01)

    p23.fadedAt = elapsed

    local targetTransparency = p23.targetTransparency

    if p23.transparency < targetTransparency then
        p23.transparency = math.min(p23.transparency + v9, targetTransparency)
    else
        p23.transparency = math.max(p23.transparency - v9, targetTransparency)
    end

    local transparency = p23.transparency

    if transparency ~= p24.applied then
        p24.applied = transparency

        for _, v12 in p24.images do
            v12.ImageTransparency = transparency
        end

        for _, v13 in p24.texts do
            v13.TextTransparency = transparency
        end

        for _, v14 in p24.strokes do
            v14.Transparency = transparency
        end
    end

    return transparency
end

function self.pop(p25, p26) -- line: 163
    -- upvalues: TweenService (copy)
    local icon = p25:getParts(p26).icon

    if not icon then
        return nil
    end

    local clone = icon:Clone()

    clone.Name = "WinterCrownPointerPop"
    clone.ImageTransparency = p25.targetTransparency
    clone.Parent = p26

    local v15 = TweenService:Create(clone, TweenInfo.new(p25.tuning.POP_TIME), {
        ImageTransparency = 1,
        Size = UDim2.fromScale(p25.tuning.POP_SIZE, p25.tuning.POP_SIZE)
    })

    p25.popTween = v15
    v15.Completed:Connect(function() -- line: 178
        -- upvalues: p25 (copy), clone (copy), v15 (copy)
        v15:Destroy()
        clone:Destroy()

        if p25.popTween == v15 then
            p25.popTween = nil
        end
    end)
    v15:Play()
end

function self.getParts(p27, p28) -- line: 187
    if p27.parts then
        return p27.parts
    end

    local t6 = {
        images = {},
        texts = {},
        strokes = {}
    }

    for _, descendant in p28:GetDescendants() do
        if descendant:IsA("ImageLabel") then
            table.insert(t6.images, descendant)
        elseif descendant:IsA("TextLabel") then
            table.insert(t6.texts, descendant)
        elseif descendant:IsA("UIStroke") then
            table.insert(t6.strokes, descendant)
        end
    end

    local PingIcon = p28:FindFirstChild("PingIcon")
    local WinterCrownLock = p28:FindFirstChild("WinterCrownLock")
    local DistanceTracker = p28:FindFirstChild("DistanceTracker")

    t6.icon = if not (if PingIcon == nil then PingIcon else PingIcon:IsA("ImageLabel")) then nil else PingIcon

    local icon = t6.icon

    t6.pulse = if icon ~= nil then icon:FindFirstChildOfClass("UIScale") else icon
    t6.lock = if not (if WinterCrownLock == nil then WinterCrownLock else WinterCrownLock:IsA("ImageLabel")) then nil else WinterCrownLock
    t6.distance = if not (if DistanceTracker == nil then DistanceTracker else DistanceTracker:IsA("TextLabel")) then nil else DistanceTracker
    p27.parts = t6

    return t6
end

return {
    WinterCrownKingPointer = self
}

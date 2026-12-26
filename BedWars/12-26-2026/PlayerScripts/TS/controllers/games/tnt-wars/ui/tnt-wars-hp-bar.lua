-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "tnt-wars-constants")
local CORE_COLORS, CORE_HP, TNT_WARS_IMAGE_ID = v1.CORE_COLORS, v1.CORE_HP, v1.TNT_WARS_IMAGE_ID
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v2 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local TNTWarsHpBar = src.Component:extend("TNTWarsHpBar")

function TNTWarsHpBar.init(p1) -- line: 18
    -- upvalues: src (copy)
    p1.flashBarOneRef = src.createRef()
    p1.outerBarOneRef = src.createRef()
    p1.percentLabelOneRef = src.createRef()
    p1.coreIconOneRef = src.createRef()
    p1.flashBarTwoRef = src.createRef()
    p1.outerBarTwoRef = src.createRef()
    p1.percentLabelTwoRef = src.createRef()
    p1.coreIconTwoRef = src.createRef()
end

function TNTWarsHpBar.render(p2) -- line: 28
    -- upvalues: DeviceUtil (copy), src (copy), TNT_WARS_IMAGE_ID (copy), Theme (copy)
    return src.createFragment({
        HpBarsContainer = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = p2.props.containerPosition,
            Size = UDim2.fromScale(0.5, 1)
        }, {
            TeamLabel = src.createElement("TextLabel", {
                RichText = true,
                TextScaled = true,
                TextStrokeTransparency = 0,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 4,
                Text = p2.props.teamLabel,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                Font = Enum.Font.Arcade,
                Position = p2.props.teamLabelPos,
                Size = UDim2.fromScale(0.5, 0.075)
            }),
            CoreBarOneInner = src.createElement("Frame", {
                BackgroundTransparency = 0.5,
                BorderSizePixel = 0,
                Position = UDim2.fromScale(p2.props.barAnchorPoint.X, 0),
                Size = UDim2.fromScale(0.8, 0.055),
                AnchorPoint = p2.props.barAnchorPoint,
                BackgroundColor3 = Theme.Gray
            }, {
                src.createElement("UIStroke", {
                    Thickness = 3,
                    Color = Color3.fromRGB(255, 255, 255)
                }),
                src.createElement("UICorner"),
                CoreOneIcon = src.createElement("ImageLabel", {
                    [src.Ref] = p2.coreIconOneRef,
                    Position = UDim2.fromScale(p2.props.barAnchorPoint.X - 0.075, -0.35),
                    Size = UDim2.fromScale(0.1, 0.1),
                    SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    Image = TNT_WARS_IMAGE_ID.PURPLE_CORE,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    ZIndex = 3
                }, {
                    CoreOnePercent = src.createElement("TextLabel", {
                        [src.Ref] = p2.percentLabelOneRef,
                        Text = "100%",
                        RichText = true,
                        Position = UDim2.fromScale(0.5, 0.58),
                        Size = UDim2.fromScale(1, 1),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundTransparency = 1,
                        Font = Enum.Font.LuckiestGuy,
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                        TextSize = DeviceUtil.isSmallScreen() and 12 or 18,
                        TextStrokeTransparency = 0,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        ZIndex = 4
                    })
                }),
                CoreBarOneFlash = src.createElement("Frame", {
                    [src.Ref] = p2.flashBarOneRef,
                    Position = UDim2.fromScale(p2.props.barAnchorPoint.X, 0),
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = p2.props.barAnchorPoint,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0,
                    ZIndex = 1
                }, { src.createElement("UICorner") }),
                CoreBarOneOuter = src.createElement("Frame", {
                    [src.Ref] = p2.outerBarOneRef,
                    Position = UDim2.fromScale(p2.props.barAnchorPoint.X, 0),
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = p2.props.barAnchorPoint,
                    BackgroundColor3 = p2.props.barColor,
                    BorderSizePixel = 0,
                    ZIndex = 2
                }, { src.createElement("UICorner") })
            }),
            CoreBarTwoInner = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.5,
                Position = UDim2.fromScale(p2.props.barAnchorPoint.X, 0.125),
                Size = UDim2.fromScale(0.7, 0.055),
                BackgroundColor3 = Theme.Gray,
                AnchorPoint = p2.props.barAnchorPoint
            }, {
                src.createElement("UIStroke", {
                    Thickness = 3,
                    Color = Color3.fromRGB(255, 255, 255)
                }),
                src.createElement("UICorner"),
                CoreTwoIcon = src.createElement("ImageLabel", {
                    [src.Ref] = p2.coreIconTwoRef,
                    Position = UDim2.fromScale(p2.props.barAnchorPoint.X - 0.075, -0.35),
                    Size = UDim2.fromScale(0.1, 0.1),
                    SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    Image = TNT_WARS_IMAGE_ID.YELLOW_CORE,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    ZIndex = 3
                }, {
                    CoreTwoPercent = src.createElement("TextLabel", {
                        [src.Ref] = p2.percentLabelTwoRef,
                        Text = "100%",
                        RichText = true,
                        Position = UDim2.fromScale(0.5, 0.58),
                        Size = UDim2.fromScale(1, 1),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundTransparency = 1,
                        Font = Enum.Font.LuckiestGuy,
                        TextSize = DeviceUtil.isSmallScreen() and 12 or 18,
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                        TextStrokeTransparency = 0,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        ZIndex = 4
                    })
                }),
                CoreBarTwoFlash = src.createElement("Frame", {
                    [src.Ref] = p2.flashBarTwoRef,
                    Position = UDim2.fromScale(p2.props.barAnchorPoint.X, 0),
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = p2.props.barAnchorPoint,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0,
                    ZIndex = 1
                }, { src.createElement("UICorner") }),
                CoreBarTwoOuter = src.createElement("Frame", {
                    [src.Ref] = p2.outerBarTwoRef,
                    Position = UDim2.fromScale(p2.props.barAnchorPoint.X, 0),
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = p2.props.barAnchorPoint,
                    BackgroundColor3 = p2.props.barColor,
                    BorderSizePixel = 0,
                    ZIndex = 2
                }, { src.createElement("UICorner") })
            })
        })
    })
end

function TNTWarsHpBar.didMount(p3) -- line: 180
    -- upvalues: CORE_COLORS (copy)
    local cores = p3.props.cores

    local function v3(p4) -- line: 183
        -- upvalues: CORE_COLORS (copy)
        local corePart = p4.corePart

        if corePart ~= nil then
            corePart = corePart.Color
        end

        return corePart == CORE_COLORS[1]
    end

    local v4

    for v5, v6 in cores do
        local _ = v5 - 1
        local corePart = v6.corePart

        if corePart ~= nil then
            corePart = corePart.Color
        end

        if corePart == CORE_COLORS[1] == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    p3.coreOne = v4

    local cores2 = p3.props.cores

    local function v7(p5) -- line: 201
        -- upvalues: CORE_COLORS (copy)
        local corePart = p5.corePart

        if corePart ~= nil then
            corePart = corePart.Color
        end

        return corePart == CORE_COLORS[2]
    end

    local v8

    for v9, v10 in cores2 do
        local _ = v9 - 1
        local corePart = v10.corePart

        if corePart ~= nil then
            corePart = corePart.Color
        end

        if corePart == CORE_COLORS[2] == true then
            v8 = v10
            break
        end

        v8 = nil
    end

    p3.coreTwo = v8
    p3:setupDamageListeners()
end

function TNTWarsHpBar.setupDamageListeners(p6) -- line: 220
    local coreOne = p6.coreOne

    if coreOne ~= nil then
        local corePart = coreOne.corePart

        if corePart ~= nil then
            corePart:GetAttributeChangedSignal("Hp"):Connect(function() -- line: 225
                -- upvalues: p6 (copy)
                p6:updateCoreOne()
            end)
        end
    end

    local coreTwo = p6.coreTwo

    if coreTwo ~= nil then
        local corePart = coreTwo.corePart

        if corePart ~= nil then
            corePart:GetAttributeChangedSignal("Hp"):Connect(function() -- line: 234
                -- upvalues: p6 (copy)
                p6:updateCoreTwo()
            end)
        end
    end
end

function TNTWarsHpBar.updateCoreOne(p7) -- line: 240
    local coreOne = p7.coreOne

    if coreOne ~= nil then
        coreOne = coreOne.corePart
    end

    if not coreOne then
        return nil
    end

    local v11 = p7.outerBarOneRef:getValue()
    local v12 = p7.flashBarOneRef:getValue()
    local v13 = p7.percentLabelOneRef:getValue()
    local v14 = p7.coreIconOneRef:getValue()

    if not (v11 and v12 and v13 and v14) then
        return nil
    end

    p7:updateIcon(p7.coreOne.corePart, v14)
    p7:updateBar(p7.coreOne.corePart, v11, v12)
    p7:updatePercent(p7.coreOne.corePart, v13)
end

function TNTWarsHpBar.updateCoreTwo(p8) -- line: 259
    local coreTwo = p8.coreTwo

    if coreTwo ~= nil then
        coreTwo = coreTwo.corePart
    end

    if not coreTwo then
        return nil
    end

    local v15 = p8.outerBarTwoRef:getValue()
    local v16 = p8.flashBarTwoRef:getValue()
    local v17 = p8.percentLabelTwoRef:getValue()
    local v18 = p8.coreIconTwoRef:getValue()

    if not (v15 and v16 and v17 and v18) then
        return nil
    end

    p8:updateIcon(p8.coreTwo.corePart, v18)
    p8:updateBar(p8.coreTwo.corePart, v15, v16)
    p8:updatePercent(p8.coreTwo.corePart, v17)
end

function TNTWarsHpBar.updateBar(_, p10, p11, p12) -- line: 278
    -- upvalues: TweenService (copy), CORE_HP (copy), v2 (copy)
    local v19 = p10:GetAttribute("Hp") / CORE_HP
    local v20 = UDim2.fromScale(v19, p11.Size.Y.Scale)

    p11.Size = v20
    task.delay(1, function() -- line: 284
        -- upvalues: p12 (copy), v20 (copy), TweenService (copy), v2 (copy)
        TweenService:Create(p12, v2, {
            Size = v20
        }):Play()
    end)
end

function TNTWarsHpBar.updatePercent(_, p14, p15) -- line: 290
    -- upvalues: CORE_HP (copy)
    local Hp = p14:GetAttribute("Hp")

    if Hp <= 0 then
        p15.Visible = false

        return nil
    end

    p15.Text = tostring((math.floor(Hp / CORE_HP * 100))) .. "%"
end

function TNTWarsHpBar.updateIcon(_, p17, p18) -- line: 299
    -- upvalues: TNT_WARS_IMAGE_ID (copy)
    if p17:GetAttribute("Hp") <= 0 then
        p18.Image = TNT_WARS_IMAGE_ID.DEAD_CORE
    end
end

return {
    TNTWarsHpBar = TNTWarsHpBar
}

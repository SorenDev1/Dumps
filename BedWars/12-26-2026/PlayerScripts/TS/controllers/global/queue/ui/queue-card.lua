-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, ColorUtil, DeviceUtil, AudioManager = out.CircularSpinner, out.ColorUtil, out.DeviceUtil, out.AudioManager
local StringUtil = out.StringUtil
local QueueState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").QueueState
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local QueueCard = src.Component:extend("QueueCard")

function QueueCard.init(p1, _) -- line: 23
    -- upvalues: Maid (copy), src (copy)
    p1.wrapperRef = src.createRef()
    p1.alive = true
    p1.leaveButtonHoverMaid = Maid.new()
    p1.matchFoundTime = -1
    p1.timeStarted = tick()
    p1.lastLeaveClick = 0
    p1:setState({
        timer = p1:getTimer(),
        queueType = src.None
    })
end

function QueueCard.getTimer(p3) -- line: 35
    -- upvalues: StringUtil (copy), QueueState (copy)
    local v1 = if p3.props.QueueState == QueueState.MATCH_FOUND then p3.matchFoundTime - p3.timeStarted else math.max(tick() - p3.timeStarted, 0)

    return StringUtil.formatCountdownTime(v1)
end

function QueueCard.setLastQueueType(p4) -- line: 44
    if p4.props.QueueData then
        p4:setState({
            queueType = p4.props.QueueData.queueType
        })
    end
end

function QueueCard.didMount(p5) -- line: 51
    -- upvalues: RuntimeLib (copy), DeviceUtil (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
    p5.timeStarted = tick()
    p5:setLastQueueType()
    TweenService:Create(p5.wrapperRef:getValue(), TweenInfo.new(0.12), {
        Size = UDim2.new(0.4, 0, DeviceUtil.isSmallScreen() and 0.09 or 0.065, 0)
    }):Play()
    RuntimeLib.Promise.defer(function() -- line: 57
        -- upvalues: p5 (copy)
        while true do
            local v5 = task.wait(0.5)

            if v5 ~= 0 and v5 == v5 then
                v5 = v5 and p5.alive
            end

            if v5 ~= 0 and v5 == v5 and v5 then
                p5:setState({
                    timer = p5:getTimer()
                })
                p5:setLastQueueType()
                continue
            end

            break
        end
    end)
    AudioManager:playAudio(GameSound.QUEUE_JOIN)
end

function QueueCard.willUpdate(p6, p7) -- line: 74
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), QueueState (copy), TweenService (copy), QueueType (copy), GameSound (copy), Theme (copy)
    local TweenService2, v6, v7, t2, fromScale, v8

    if p7.QueueState ~= QueueState.MATCH_FOUND or p6.props.QueueState == QueueState.MATCH_FOUND then
        local TweenService2, v10, v11, t3, fromScale, v12

        if p6.props.QueueState == QueueState.MATCH_FOUND and p7.QueueState ~= QueueState.MATCH_FOUND then
            TweenService2 = TweenService
            v10 = p6.wrapperRef:getValue()
            v11 = TweenInfo.new(0.2)
            t3 = {
                BackgroundColor3 = ColorUtil.hexColor(6580135)
            }
            fromScale = UDim2.fromScale
            v12 = if DeviceUtil.isSmallScreen() then 0.09 else 0.065
            t3.Size = fromScale(0.4, v12)
            TweenService2:Create(v10, v11, t3):Play()
        end
    else
        p6.matchFoundTime = tick()
        TweenService2 = TweenService
        v6 = p6.wrapperRef:getValue()
        v7 = TweenInfo.new(0.2)
        t2 = {
            BackgroundColor3 = Theme.backgroundSuccess
        }
        fromScale = UDim2.fromScale
        v8 = if DeviceUtil.isSmallScreen() then 0.12 else 0.08
        t2.Size = fromScale(0.4, v8)
        TweenService2:Create(v6, v7, t2):Play()

        if p6.props.QueueData and p6.props.QueueData.queueType == QueueType.HALLOWEEN_EVENT then
            AudioManager:playAudio(GameSound.USE_HALLOWEEN_KEY)
        end
    end
end

function QueueCard.willUnmount(p8) -- line: 93
    p8.leaveButtonHoverMaid:DoCleaning()
    p8.alive = false
end

function QueueCard.render(p9) -- line: 97
    -- upvalues: Flamework (copy), CircularSpinner (copy), ColorUtil (copy), AudioManager (copy), QueueState (copy), src (copy), TweenService (copy), Workspace (copy), BedwarsImageId (copy), GameSound (copy)
    local QUEUE_SATELLITE = BedwarsImageId.QUEUE_SATELLITE
    local v13 = if p9.props.QueueState == QueueState.MATCH_FOUND then "Teleporting to match" else "Searching for match"
    local t4 = {
        [src.Ref] = p9.wrapperRef,
        Size = UDim2.fromScale(0.4, 0),
        Position = UDim2.fromScale(0.5, 0.01),
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = ColorUtil.hexColor(6580135),
        BorderSizePixel = 0
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 7.372093023255814,
            DominantAxis = "Height"
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center"
        }),
        src.createElement("Frame", {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.3, 0)
        }),
        src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7, 0.7),
            Image = QUEUE_SATELLITE
        })
    }
    local v14 = #t5
    local t6 = {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(4.172093023255814, 0.8)
    }
    local t7 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.06, 0),
            PaddingTop = UDim.new(0.08, 0),
            PaddingBottom = UDim.new(0.08, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center"
        }),
        src.createElement("TextLabel", {
            Font = "Roboto",
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextXAlignment = "Left",
            Text = v13,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(1, 0.6)
        })
    }
    local v15 = #t7
    local v16 = p9.state.queueType ~= nil and src.createElement("TextLabel", {
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextXAlignment = "Left",
        Text = Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(p9.state.queueType).title,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        Size = UDim2.fromScale(1, 0.4)
    })

    if v16 then
        t7[v15 + 1] = v16
    end

    t5[v14 + 1] = src.createElement("Frame", t6, t7)
    t5[v14 + 2] = src.createElement("Frame", {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1.4, 0.8)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center"
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.1, 0)
        }),
        src.createElement("TextLabel", {
            Font = "Roboto",
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextXAlignment = "Left",
            Text = p9.state.timer,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(1, 0.6)
        }, {
            src.createElement("UIPadding", {
                PaddingRight = UDim.new(0.2, 0)
            })
        })
    })

    local v17 = (p9.props.QueueState == QueueState.LEAVING_QUEUE or p9.props.QueueState == QueueState.NONE) and src.createElement(CircularSpinner, {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(0.5, 0.5)
    })

    if v17 then
        t5[v14 + 3] = v17
    end

    local v18 = #t5
    local v19 = (p9.props.QueueState == QueueState.JOINING_QUEUE or p9.props.QueueState == QueueState.IN_QUEUE) and src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.5, 0.5),
        SizeConstraint = "RelativeYY",
        Image = BedwarsImageId.QUEUE_CLOSE,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [src.Event.MouseButton1Click] = function() -- line: 227
            -- upvalues: p9 (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            if Workspace:GetServerTimeNow() - p9.lastLeaveClick > 10 then
                p9.props.OnLeaveQueue()
                p9.lastLeaveClick = Workspace:GetServerTimeNow()
            end
        end,
        [src.Event.MouseEnter] = function(p10) -- line: 234
            -- upvalues: p9 (copy), TweenService (copy)
            p9.leaveButtonHoverMaid:DoCleaning()

            local v20 = TweenService:Create(p10, TweenInfo.new(0.12), {
                ImageTransparency = 0.4
            })

            v20:Play()
            p9.leaveButtonHoverMaid:GiveTask(function() -- line: 240
                -- upvalues: v20 (copy)
                v20:Cancel()
            end)
        end,
        [src.Event.MouseLeave] = function(p11) -- line: 244
            -- upvalues: p9 (copy), TweenService (copy)
            p9.leaveButtonHoverMaid:DoCleaning()

            local v21 = TweenService:Create(p11, TweenInfo.new(0.12), {
                ImageTransparency = 0
            })

            v21:Play()
            p9.leaveButtonHoverMaid:GiveTask(function() -- line: 250
                -- upvalues: v21 (copy), p9 (copy)
                p9.leaveButtonHoverMaid:GiveTask(function() -- line: 251
                    -- upvalues: v21 (copy)
                    v21:Cancel()
                end)
            end)
        end
    })

    if v19 then
        t5[v18 + 1] = v19
    end

    t5[#t5 + 1] = src.createElement("Frame", {
        SizeConstraint = "RelativeYY",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.3, 0)
    })

    return src.createElement("Frame", t4, t5)
end

return {
    QueueCard = QueueCard
}

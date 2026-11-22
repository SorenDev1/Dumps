-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, GameCoreClientSyncEvents = out.ColorUtil, out.DeviceUtil, out.Empty, out.GameCoreClientSyncEvents
local getLegacyMobileLayoutDimensions = out.getLegacyMobileLayoutDimensions
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local SprintUI = src.Component:extend("SprintUI")

function SprintUI.init(p1, _) -- line: 21
    -- upvalues: DeviceUtil (copy), Maid (copy), src (copy), Players (copy)
    p1.maid = Maid.new()
    p1.arrowRef = src.createRef()
    p1.positionMaid = Maid.new()

    local v1 = DeviceUtil.isHoarceKat()
    local v2 = not not Players.LocalPlayer and not not (v1 or Players.LocalPlayer:GetAttribute("Sprinting") == true)
    local v3 = not not (v1 or Players.LocalPlayer:GetAttribute("SprintHighlighted") == true)
    local v4 = p1:getUpdatedStateFromMobileLayout()
    local t1 = {
        sprinting = v2
    }

    for v5, v6 in v4 do
        t1[v5] = v6
    end

    t1.size = v4.size or src.None
    t1.sprintHighlight = v3
    p1:setState(t1)
end

function SprintUI.didMount(p3) -- line: 43
    -- upvalues: DeviceUtil (copy), GameCoreClientSyncEvents (copy), KnitClient (copy), src (copy), Players (copy)
    if DeviceUtil.isHoarceKat() then
        return nil
    end

    if Players.LocalPlayer then
        p3.maid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Sprinting"):Connect(function() -- line: 48
            -- upvalues: p3 (copy), Players (copy)
            p3:setState({
                sprinting = Players.LocalPlayer:GetAttribute("Sprinting") == true
            })
        end))
        p3.maid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("SprintHighlighted"):Connect(function() -- line: 53
            -- upvalues: p3 (copy), Players (copy)
            p3:setState({
                sprintHighlight = Players.LocalPlayer:GetAttribute("SprintHighlighted") == true
            })
        end))
    end

    KnitClient.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():andThen(function() -- line: 59
        -- upvalues: p3 (copy), src (copy)
        local v7 = p3:getUpdatedStateFromMobileLayout()
        local t2 = {}

        for v8, v9 in v7 do
            t2[v8] = v9
        end

        t2.size = v7.size or src.None
        p3:setState(t2)
    end)

    local v10 = GameCoreClientSyncEvents.MobileLayoutRegistered:connect(function() -- line: 69
        -- upvalues: p3 (copy), src (copy)
        local v11 = p3:getUpdatedStateFromMobileLayout()
        local t3 = {}

        for v12, v13 in v11 do
            t3[v12] = v13
        end

        t3.size = v11.size or src.None
        p3:setState(t3)
    end)

    p3.maid:GiveTask(v10)
    p3.maid:GiveTask(KnitClient.Controllers.SprintController.blockSprintStatusSignal:Connect(function(p4) -- line: 80
        -- upvalues: p3 (copy)
        p3:setState({
            isSprintBlocked = p4
        })
    end))
end

function SprintUI.willUnmount(p5) -- line: 86
    p5.maid:DoCleaning()
    p5.positionMaid:DoCleaning()
end

function SprintUI.didUpdate(p6, _, p8) -- line: 90
    -- upvalues: Maid (copy), TweenService (copy)
    if p8.sprintHighlight == p6.state.sprintHighlight then
        return
    end

    p6.positionMaid:DoCleaning()
    p6.positionMaid = Maid.new()

    if p6.state.sprintHighlight then
        local v14 = TweenService:Create(p6.arrowRef:getValue(), TweenInfo.new(0.5), {
            Position = UDim2.fromScale(0.5, -0.8)
        })
        local v15 = TweenService:Create(p6.arrowRef:getValue(), TweenInfo.new(0.5), {
            Position = UDim2.fromScale(0.5, -0.45)
        })

        v14:Play()
        p6.positionMaid:GiveTask(v14.Completed:Connect(function() -- line: 105
            -- upvalues: v15 (copy)
            v15:Play()
        end))
        p6.positionMaid:GiveTask(v15.Completed:Connect(function() -- line: 108
            -- upvalues: v14 (copy)
            v14:Play()
        end))
    end
end

function SprintUI.render(p9) -- line: 114
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), TweenService (copy), BedwarsImageId (copy), images (copy)
    local t4 = {
        Size = p9.state.size,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = p9.state.position
    }
    local t5 = {
        HighlightedSlotArrow = src.createElement("ImageLabel", {
            [src.Ref] = p9.arrowRef,
            Size = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, -0.7),
            Image = images.ui.common.ui_arrow,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            ZIndex = 2,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            Visible = p9.state.sprintHighlight and not p9.state.sprinting
        })
    }
    local v16 = #t5
    local t7 = {
        Image = if p9.state.sprinting then BedwarsImageId.SPRINT_ON_MOBILE else BedwarsImageId.SPRINT_OFF_MOBILE,
        Active = not p9.state.isSprintBlocked,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ImageTransparency = p9.state.isSprintBlocked and 0.7 or 0,
        [src.Event.MouseButton1Click] = function() -- line: 145
            -- upvalues: p9 (copy)
            local OnClick = p9.props.OnClick

            if OnClick ~= nil then
                OnClick()
            end
        end,
        [src.Event.TouchTap] = function(p10) -- line: 151
            -- upvalues: TweenService (copy)
            TweenService:Create(p10, TweenInfo.new(0.06), {
                ImageTransparency = 0.5
            }):Play()
            task.wait(0.06)
            TweenService:Create(p10, TweenInfo.new(0.06), {
                ImageTransparency = 0
            }):Play()
        end
    }
    local t8 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = "Height"
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    }
    local v17 = #t8
    local sprintHighlight = p9.state.sprintHighlight and not p9.state.sprinting and src.createElement("UIStroke", {
        Thickness = 2,
        Color = ColorUtil.WHITE
    })

    if sprintHighlight then
        t8[v17 + 1] = sprintHighlight
    end

    t5[v16 + 1] = src.createElement("ImageButton", t7, t8)

    return src.createElement(Empty, t4, t5)
end

function SprintUI.getUpdatedStateFromMobileLayout(_) -- line: 181
    -- upvalues: Flamework (copy), DeviceUtil (copy), getLegacyMobileLayoutDimensions (copy)
    return {
        position = if DeviceUtil.isHoarceKat() then getLegacyMobileLayoutDimensions().Sprint.position else Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonPosition("Sprint") or UDim2.fromOffset(0, 0),
        size = if DeviceUtil.isHoarceKat() then getLegacyMobileLayoutDimensions().Sprint.size else Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonSize("Sprint")
    }
end

return {
    SprintUI = SprintUI
}

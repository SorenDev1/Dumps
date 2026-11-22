-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, UIUtil = out.ColorUtil, out.Empty, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "global", "inventory", "ui", "item-viewport").ItemViewport
local BarbarianKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "barbarian", "barbarian-kit").BarbarianKit
local BarbarianRageBar = src.Component:extend("BarbarianRageBar")

function BarbarianRageBar.init(p1) -- line: 16
    -- upvalues: src (copy)
    p1.progressRef = src.createRef()
end

function BarbarianRageBar.updateFill(p2) -- line: 19
    -- upvalues: Players (copy), TweenService (copy), BarbarianKit (copy)
    local v1 = BarbarianKit.getSwordProgress(Players.LocalPlayer)
    local prev, next = v1.prev, v1.next

    if next == nil then
        prev = BarbarianKit.SwordProgression[#BarbarianKit.SwordProgression - 2 + 1]
        next = BarbarianKit.SwordProgression[#BarbarianKit.SwordProgression - 1 + 1]
    end

    local v3 = math.clamp((p2.props.store.Kit.barbarianRage - prev.rage) / (next.rage - prev.rage), 0.001, 1)
    local v4 = p2.progressRef:getValue()

    if v4 then
        TweenService:Create(v4, TweenInfo.new(0.3), {
            Size = UDim2.fromScale(v3, 0.25)
        }):Play()
    end
end

function BarbarianRageBar.didMount(p3) -- line: 37
    p3:updateFill()
end

function BarbarianRageBar.didUpdate(p4, p5) -- line: 40
    if p5.store.Kit.barbarianRage ~= p4.props.store.Kit.barbarianRage then
        p4:updateFill()
    end
end

function BarbarianRageBar.render(p6) -- line: 45
    -- upvalues: ColorUtil (copy), Empty (copy), UIUtil (copy), src (copy), Players (copy), ItemViewport (copy), BarbarianKit (copy)
    local v5 = BarbarianKit.getSwordProgress(Players.LocalPlayer)
    local prev, next = v5.prev, v5.next

    if next == nil then
        prev = BarbarianKit.SwordProgression[#BarbarianKit.SwordProgression - 2 + 1]
        next = BarbarianKit.SwordProgression[#BarbarianKit.SwordProgression - 1 + 1]
    end

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UIUtil:getActionBarPosition(),
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromScale(0.35, 0.04)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 12.441176470588236
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center"
        }),
        src.createElement(ItemViewport, {
            SizeConstraint = "RelativeYY",
            ItemType = prev.item,
            Size = UDim2.fromScale(1, 1)
        }),
        src.createElement(Empty, {
            SizeConstraint = "RelativeYY",
            Size = UDim2.fromScale(10.441176470588236, 1)
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.05, 0),
                PaddingRight = UDim.new(0.05, 0)
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 0.5,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 0.25),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }),
            src.createElement("Frame", {
                [src.Ref] = p6.progressRef,
                Size = UDim2.fromScale(0, 0.25),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                BorderSizePixel = 0
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new(ColorUtil.hexColor(16578693), ColorUtil.hexColor(16433185))
                })
            })
        }),
        src.createElement(ItemViewport, {
            SizeConstraint = "RelativeYY",
            ItemType = next.item,
            Size = UDim2.fromScale(1, 1)
        })
    })
end

return {
    BarbarianRageBarWrapper = function(p7) -- BarbarianRageBarWrapper | line: 111
        -- upvalues: src (copy), BarbarianRageBar (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(BarbarianRageBar, {
                store = p7.store
            })
        })
    end,
    BarbarianRageBar = BarbarianRageBar
}

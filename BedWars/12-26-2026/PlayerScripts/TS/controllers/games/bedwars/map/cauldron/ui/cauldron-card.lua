-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, AudioManager, UIUtil = out.Button, out.ColorUtil, out.AudioManager, out.UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CauldronCard = src.Component:extend("CauldronCard")

function CauldronCard.init(p1) -- line: 18
    -- upvalues: Maid (copy), src (copy)
    p1.ref = src.createRef()
    p1.maid = Maid.new()
end

function CauldronCard.didMount(p2) -- line: 22
    -- upvalues: AudioManager (copy), UIUtil (copy), UserInputService (copy), GameSound (copy)
    if UserInputService.GamepadEnabled and not UserInputService.MouseEnabled then
        local v1 = p2.ref:getValue()

        if v1 then
            UIUtil:selectGui(v1)
            p2.maid:GiveTask(v1.MouseButton1Down:Connect(function() -- line: 27
                -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
                if p2:hasEnough() then
                    p2:purchase()
                else
                    AudioManager:playAudio(GameSound.UI_CLICK)
                end
            end))
        end
    end
end

function CauldronCard.willUnmount(p3) -- line: 37
    p3.maid:DoCleaning()
end

function CauldronCard.purchase(p4) -- line: 40
    p4.props.Purchased()
end

function CauldronCard.hasEnough(p5) -- line: 43
    local v2

    for v3, v4 in p5.props.ObservedInventory.inventory.items do
        local _ = v3 - 1

        if v4.itemType == p5.props.Currency == true then
            v2 = v4
            break
        end

        v2 = nil
    end

    if v2 ~= nil then
        v2 = v2.amount
    end

    if v2 == nil then
        v2 = 0
    end

    return p5.props.Price <= v2
end

function CauldronCard.render(p6) -- line: 74
    -- upvalues: Button (copy), ColorUtil (copy), AudioManager (copy), src (copy), getItemMeta (copy), ItemUtil (copy), GameSound (copy), Theme (copy)
    local v5 = p6:hasEnough()
    local t1 = {
        [src.Ref] = p6.ref,
        Size = p6.props.Size or UDim2.fromScale(0.2, 1),
        Position = UDim2.fromScale(0.5, 0.15),
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Theme.backgroundPrimary,
        BorderSizePixel = 0,
        LayoutOrder = p6.props.LayoutOrder,
        AutoButtonColor = false,
        Selectable = true,
        Modal = true
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.01, 0)
        })
    }
    local v6 = #t2
    local AspectRatio = p6.props.AspectRatio

    if AspectRatio == nil then
        AspectRatio = 0.8275862068965517
    end

    local t3 = {
        AspectRatio = AspectRatio,
        DominantAxis = "Height"
    }

    t2[v6 + 1] = src.createElement("UIAspectRatioConstraint", t3)
    t2[v6 + 2] = src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.95, 0.12),
        Position = UDim2.fromScale(0.5, 0.015),
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Theme.backgroundSecondary
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.01, 0)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            RichText = true,
            Font = "Roboto",
            Text = "<b>" .. p6.props.Name .. "</b>",
            Size = UDim2.fromScale(0.95, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
    t2[v6 + 3] = src.createElement("TextLabel", {
        Text = "",
        TextScaled = true,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Center",
        TextYAlignment = "Top",
        Size = UDim2.fromScale(0.94, 0.325),
        Position = UDim2.fromScale(0.5, 0.42),
        AnchorPoint = Vector2.new(0.5, 0),
        TextColor3 = ColorUtil.hexColor(13948390)
    })

    local v7

    if v5 then
        local t4 = {
            Size = UDim2.fromScale(0.92, 0.78),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Theme.backgroundSuccess
        }
        local ButtonTextOverride = p6.props.ButtonTextOverride

        t4.Text = if ButtonTextOverride == nil then "" else ButtonTextOverride
        t4.Selectable = false

        t4.OnClick = function() -- line: 157
            -- upvalues: p6 (copy)
            p6:purchase()
        end

        t4[src.Event.MouseButton2Click] = function() -- line: 160
            -- upvalues: p6 (copy)
            p6:purchase()
        end

        t4.TextLabel = {
            Size = UDim2.fromScale(0.8, 0.85)
        }
        v7 = src.createElement(Button, t4)
    else
        v7 = src.createElement(Button, {
            Selectable = false,
            Size = UDim2.fromScale(0.92, 0.78),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Theme.backgroundError,
            Text = "<b>Not Enough Items</b>\n<font color=\"" .. ColorUtil.richTextColor(getItemMeta(p6.props.Currency).displayNameColor or Color3.fromRGB(255, 255, 255)) .. "\"><b>" .. tostring(p6.props.Price) .. " " .. ItemUtil.getDisplayName(p6.props.Currency) .. "</b></font>",
            OnClick = function() -- OnClick | line: 175
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
            end,
            TextLabel = {
                Size = UDim2.fromScale(0.8, 0.85)
            }
        })
    end

    local t6 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 0.15),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    }

    t7[#t7 + 1] = v7
    t2.ActionsSection = src.createElement("Frame", t6, t7)

    return src.createElement("ImageButton", t1, t2)
end

return {
    CauldronCard = CauldronCard
}

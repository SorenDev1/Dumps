-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, Countdown, Empty = out.Button, out.Countdown, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: Button (copy), Countdown (copy), Empty (copy), src (copy), Workspace (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState

    local function v2() -- line: 14
        -- upvalues: p1 (copy)
        if not p1.Equipped then
            p1.EquipKit()
        end
    end

    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 1)
    }
    local t2 = {}
    local v3 = #t2
    local ActiveRental = p1.ActiveRental

    if ActiveRental ~= nil then
        ActiveRental = ActiveRental.endTime
    end

    local v4 = ActiveRental ~= nil

    if v4 then
        local t3 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center"
            })
        }
        local v5 = #t3
        local t4 = {
            EndTime = p1.ActiveRental.endTime
        }
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local ActiveRental = p1.ActiveRental

        if ActiveRental ~= nil then
            ActiveRental = ActiveRental.endTime
        end

        t4.PreText = " (" .. (ActiveRental < ServerTimeNow and "Expired" or "")
        t4.PostText = ")"
        t4.TextLabel = {
            TextTransparency = 0.3,
            Size = UDim2.fromScale(0.5, 0.5)
        }
        t3[v5 + 1] = src.createElement(Countdown, t4)
        v4 = src.createFragment(t3)
    end

    local t5 = {
        Selectable = true,
        LayoutOrder = 3,
        Text = "<b>" .. (p1.Equipped and "EQUIPPED" or "EQUIP") .. "</b>",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundSuccess,
        OnClick = v2,
        TextLabel = {
            Size = UDim2.fromScale(0, 0.5),
            AutomaticSize = Enum.AutomaticSize.X
        }
    }
    local t6 = {}
    local v6 = #t6

    if v4 then
        t6[v6 + 1] = v4
    end

    t2[v3 + 1] = src.createElement(Button, t5, t6)

    local v7 = p1.ActiveRental and src.createElement("Frame", {
        Size = UDim2.fromScale(0.6, 0.6),
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(73, 83, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(114, 122, 255))
            })
        }),
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7, 0.7),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = BedwarsImageId.HUD_TIMER_ICON
        })
    })

    if v7 then
        t2[v3 + 2] = v7
    end

    return src.createElement(Empty, t1, t2)
end

return {
    KitShopEquipButton = src2.new(src)(v1)
}

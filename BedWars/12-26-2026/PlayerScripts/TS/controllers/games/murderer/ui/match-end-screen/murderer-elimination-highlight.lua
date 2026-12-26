-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, PlayerRender = out.ColorUtil, out.Empty, out.PlayerRender
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MurderGameConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderGameConstants
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Empty (copy), PlayerRender (copy), src (copy), MurderGameConstants (copy), BedwarsImageId (copy)
    local _ = p2.useState
    local t1 = {
        Size = UDim2.fromScale(0.3, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.04, 0)
        })
    }
    local v4 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.5),
        PlayerUserId = p1.UserId,
        ImageTransparency = p1.IsVictim and 0.3 or 0
    }
    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    }
    local v5 = #t4
    local v6 = p1.IsVictim and src.createFragment({
        DeadIcon = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.6, 0.6),
            Position = UDim2.fromScale(0.9, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = BedwarsImageId.PIRATE_SKULL_ICON
        })
    })

    if v6 then
        t4[v5 + 1] = v6
    end

    t2[v4 + 1] = src.createElement(PlayerRender, t3, t4)
    t2.DisplayName = src.createElement("TextLabel", {
        TextScaled = true,
        Font = "GothamBlack",
        TextXAlignment = "Center",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.24),
        Text = p1.DisplayName,
        TextColor3 = ColorUtil.WHITE
    })
    t2.Role = src.createElement("TextLabel", {
        TextScaled = true,
        Font = "GothamBlack",
        TextXAlignment = "Center",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.14),
        Text = string.upper(p1.Role),
        TextColor3 = MurderGameConstants:getRoleColor(p1.Role)
    })

    return src.createFragment({
        PlayerElimCard = src.createElement(Empty, t1, t2)
    })
end

return {
    MurdererEliminationHighlight = src2.new(src)(v1)
}

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, PlayerRender = out.ColorUtil, out.Empty, out.PlayerRender
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v2(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), PlayerRender (copy), v1 (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        Face = "Front",
        ResetOnSpawn = false,
        Adornee = p1.Adornee
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        Size = UDim2.fromScale(0.5, 0.7),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local _ = #t4
    local t5 = {}
    local n1 = 0

    for _ in p1.WinningPlayers do
        n1 += 1
    end

    t5.Text = "<b>" .. tostring(n1) .. " / " .. tostring(p1.NumActivePlayers) .. "</b>"
    t5.TextColor3 = ColorUtil.WHITE
    t5.TextScaled = true
    t5.RichText = true
    t5.BackgroundTransparency = 1
    t5.TextXAlignment = "Center"
    t5.Size = UDim2.fromScale(0.95, 0.3)
    t5.LayoutOrder = 1
    t4.Counter = src.createElement("TextLabel", t5)

    local v4 = v1.keys(p1.WinningPlayers)

    local function v5(p3) -- line: 51
        -- upvalues: PlayerRender (copy), src (copy)
        return src.createFragment({
            PlayerRender = src.createElement(PlayerRender, {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.21, 1),
                PlayerUserId = p3.UserId
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                })
            })
        })
    end

    local v7 = table.create(#v4)

    for v8, v9 in v4 do
        v7[v8] = v5(v9, v8 - 1, v4)
    end

    local t6 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.3)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v10 = #t7

    for v11, v12 in v7 do
        t7[v10 + v11] = v12
    end

    t4.PlayerRendersList = src.createElement(Empty, t6, t7)
    t4.Description = src.createElement("TextLabel", {
        Text = "<b>Next Scene</b>",
        TextScaled = true,
        RichText = true,
        BackgroundTransparency = 1,
        TextXAlignment = "Center",
        LayoutOrder = 3,
        TextColor3 = ColorUtil.WHITE,
        Size = UDim2.fromScale(0.95, 0.3),
        Position = UDim2.fromScale(0.5, 0.8),
        AnchorPoint = Vector2.new(0.5, 1)
    })
    t2.Container = src.createElement(Empty, t3, t4)

    return src.createFragment({
        ObbyWinAreaSurface = src.createElement("SurfaceGui", t1, t2)
    })
end

return {
    ObbyWinArea = src2.new(src)(v2)
}

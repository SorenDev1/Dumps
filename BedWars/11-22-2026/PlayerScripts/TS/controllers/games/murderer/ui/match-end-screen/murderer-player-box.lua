-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, PlayerRender = out.ColorUtil, out.PlayerRender
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MurderGameRole = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murder-game-roles").MurderGameRole
local MurderGameConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderGameConstants
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), PlayerRender (copy), src (copy), MurderGameRole (copy), MurderGameConstants (copy), BedwarsImageId (copy)
    local _ = p2.useState
    local t1 = {
        BorderSizePixel = 0,
        PlayerUserId = p1.UserId,
        BackgroundColor3 = Color3.fromRGB(51, 51, 51),
        ImageTransparency = p1.IsDead and 0.75 or 0
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    }
    local v2 = #t2
    local v3 = p1.IsDead and src.createFragment({
        DeadIcon = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 11,
            Size = UDim2.fromScale(0.4, 0.4),
            Position = UDim2.fromScale(0.9, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = BedwarsImageId.PIRATE_SKULL_ICON
        })
    })

    if v3 then
        t2[v2 + 1] = v3
    end

    local v4 = #t2
    local v5 = p1.Role == MurderGameRole.MURDERER and src.createElement("TextLabel", {
        TextScaled = true,
        TextXAlignment = "Center",
        Font = "GothamBlack",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.8, 0.2),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.05),
        Text = tostring(p1.NumElims) .. " KILLS",
        TextColor3 = ColorUtil.WHITE
    })

    if v5 then
        t2[v4 + 1] = v5
    end

    t2[#t2 + 1] = src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.1),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = MurderGameConstants:getRoleColor(p1.Role)
    })

    return src.createElement(PlayerRender, t1, t2)
end

return {
    MurdererPlayerBox = src2.new(src)(v1)
}

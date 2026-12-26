-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), KnitClient (copy), src (copy), Players (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p1.UserId) .. "&w=48&h=48"
    local t1 = {}
    local v3 = #t1
    local t2 = {
        Size = UDim2.fromOffset(210, 53),
        Position = UDim2.fromOffset(p1.ScreenPosition.X, p1.ScreenPosition.Y),
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 22
            -- upvalues: p1 (copy), KnitClient (copy), Players (copy)
            local PlayerByUserId = Players:GetPlayerByUserId(p1.UserId)

            if not PlayerByUserId then
                return nil
            end

            KnitClient.Controllers.PlayerProfileUIController:openPlayerProfile(PlayerByUserId)
        end
    }
    local t3 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.9622641509433962
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.9, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.04, 0.5),
            Image = v2
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        ActionName = src.createElement("TextLabel", {
            Text = "VIEW PROFILE",
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(0.7, 0.8),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.SemiBold),
            TextXAlignment = Enum.TextXAlignment.Center
        })
    }
    local v4 = #t3
    local v5 = p1.HelperText ~= nil and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Size = UDim2.fromScale(0.7, 0.4),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, -0.5),
        Text = p1.HelperText,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.SemiBold),
        TextXAlignment = Enum.TextXAlignment.Center
    }, {
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = Color3.fromRGB(0, 0, 0)
        })
    })

    if v5 then
        t3[v4 + 1] = v5
    end

    t1[v3 + 1] = src.createElement("ImageButton", t2, t3)

    return src.createFragment({
        PlayerInfo = src.createElement("ScreenGui", {}, t1)
    })
end

return {
    PlayerInfoBillboard = src2.new(src)(v1)
}

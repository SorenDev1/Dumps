-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutCubic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutCubic
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "bw-player-render")
local BWPlayerRender, PlayerRenderFallbackMode = v1.BWPlayerRender, v1.PlayerRenderFallbackMode
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta

local function v2(p1, p2) -- line: 20
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), OutCubic (copy), Maid (copy), src (copy), Players (copy), default (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy), images (copy), BedwarsKitMeta (copy), GamePlayerUtil (copy), RankMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(nil)
    local v5 = src.createRef()
    local v6 = not not (DeviceUtil.isHoarceKat() or p1.CardData.Player.userId == Players.LocalPlayer.UserId)
    local PlayerByUserId = Players:GetPlayerByUserId(p1.CardData.Player.userId)
    local v7 = if DeviceUtil.isHoarceKat() then p1.CardData.Player.displayName elseif PlayerByUserId then GamePlayerUtil.getGamePlayer(PlayerByUserId):getDisplayName() else nil

    useEffect(function() -- line: 28
        -- upvalues: v5 (copy), OutCubic (copy), default (copy)
        local v8 = v5:getValue()

        if v8 then
            default(0.2, OutCubic, function(p3) -- line: 31
                -- upvalues: v8 (copy)
                v8.Position = p3
            end, UDim2.fromScale(1.05, 0.1), UDim2.fromScale(1.05, 0.5))
        end
    end, { p1.CardData.Kit })
    useEffect(function() -- line: 36
        -- upvalues: p1 (copy), v4 (copy), KnitClient (copy), Maid (copy), Players (copy), images (copy), RankMeta (copy)
        local v9 = Maid.new()

        v9:GiveTask(task.spawn(function() -- line: 38
            -- upvalues: p1 (copy), v4 (copy), KnitClient (copy), Players (copy), images (copy), RankMeta (copy)
            if not Players:GetPlayerByUserId(p1.CardData.Player.userId) then
                return nil
            end

            KnitClient.Controllers.RankController:getRanks({ p1.CardData.Player.userId }):andThen(function(p4) -- line: 44
                -- upvalues: p1 (copy), v4 (copy), images (copy), RankMeta (copy)
                local v10

                for v11, v12 in p4 do
                    local _ = v11 - 1

                    if v12.userId == p1.CardData.Player.userId == true then
                        v10 = v12
                        break
                    end

                    v10 = nil
                end

                if not v10 then
                    return nil
                end

                v4(if v10.rankDivision == nil then images.ui.common.placeholders.no_image else RankMeta[v10.rankDivision].image)
            end)
        end))

        return function() -- line: 67
            -- upvalues: v9 (copy)
            v9:DoCleaning()
        end
    end, { p1.CardData.Player.userId })

    local t1 = {
        ClipsDescendants = true,
        BorderSizePixel = 0,
        Size = p1.Size or UDim2.fromScale(1, 0.2),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t3 = {
        src.createElement("UIGradient", {
            Rotation = 0,
            Color = ColorSequence.new(if p1.CardData.KitLockedIn then {
                ColorSequenceKeypoint.new(0, p1.CardData.TeamColor or Color3.fromRGB(62, 174, 255)),
                ColorSequenceKeypoint.new(1, if p1.CardData.TeamColor then ColorUtil.darken(p1.CardData.TeamColor, 0.6) else Color3.fromRGB(42, 113, 165))
            } else {
                ColorSequenceKeypoint.new(0, if p1.CardData.TeamColor then ColorUtil.darken(p1.CardData.TeamColor, 0.3) else Color3.fromRGB(42, 113, 165)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
            })
        }),
        src.createElement(BWPlayerRender, {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            FallbackMode = PlayerRenderFallbackMode.NONE,
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            PlayerUserId = p1.CardData.Player.userId
        })
    }
    local v14 = #t3
    local v15 = p1.CardData.Kit ~= nil and src.createFragment({
        KitImage = src.createElement("ImageLabel", {
            Image = BedwarsKitMeta[p1.CardData.Kit].renderImage,
            BorderSizePixel = 0,
            ScaleType = Enum.ScaleType.Crop,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1.5, 1.5),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1.05, 0.5),
            ImageTransparency = p1.CardData.KitLockedIn and 0 or 0.4,
            ZIndex = 1,
            [src.Ref] = v5
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })

    if v15 then
        t3[v14 + 1] = v15
    end

    local v16 = #t3
    local v17 = v3 ~= nil and src.createElement("ImageLabel", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = v3,
        ScaleType = Enum.ScaleType.Fit,
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v17 then
        t3[v16 + 1] = v17
    end

    local _ = #t3
    local t6 = {
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 0.2),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t7 = {
        PlayerName = src.createElement("TextLabel", {
            TextScaled = true,
            AutoLocalize = false,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = UDim2.fromScale(0.48, 1),
            Position = UDim2.fromScale(0.02, 0),
            Text = v7,
            TextColor3 = if v6 then Color3.fromRGB(255, 204, 92) else Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.SourceSansBold
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    }
    local _ = #t7
    local t9 = {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.98, 0),
        Size = UDim2.fromScale(0.48, 1)
    }
    local ActionText = p1.CardData.ActionText

    t9.Text = if ActionText == nil then "" else ActionText
    t9.TextColor3 = Color3.fromRGB(255, 255, 255)
    t9.TextXAlignment = Enum.TextXAlignment.Right
    t9.TextScaled = true
    t9.TextTransparency = p1.CardData.KitLockedIn and 0 or 0.25
    t9.Font = Enum.Font.SourceSansBold
    t9.AutoLocalize = false
    t9.BorderSizePixel = 0
    t9.BackgroundTransparency = 1
    t9.ZIndex = 2
    t7.KitOrActionName = src.createElement("TextLabel", t9, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    t3.TextBackgroundBar = src.createElement("Frame", t6, t7)

    return src.createFragment({
        MatchDraftPlayerCard = src.createElement("Frame", t1, t3)
    })
end

return {
    MatchDraftPlayerCard = src2.new(src)(v2)
}

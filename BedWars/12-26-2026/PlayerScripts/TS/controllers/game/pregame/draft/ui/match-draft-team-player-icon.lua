-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "bw-player-render")
local BWPlayerRender, PlayerRenderFallbackMode = v1.BWPlayerRender, v1.PlayerRenderFallbackMode
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local PlayerVoteStroke = RuntimeLib.import(script, script.Parent, "player-vote-stroke").PlayerVoteStroke

local function v2(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), Empty (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy), images (copy), RankMeta (copy), PlayerVoteStroke (copy)
    local useEffect = p2.useEffect
    local v3, v4 = p2.useState(nil)

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v4 (copy), KnitClient (copy), Maid (copy), Players (copy), images (copy), RankMeta (copy)
        local v5 = Maid.new()

        v5:GiveTask(task.spawn(function() -- line: 23
            -- upvalues: p1 (copy), v4 (copy), KnitClient (copy), Players (copy), images (copy), RankMeta (copy)
            if not Players:GetPlayerByUserId(p1.Player.userId) then
                return nil
            end

            KnitClient.Controllers.RankController:getRanks({ p1.Player.userId }):andThen(function(p3) -- line: 29
                -- upvalues: p1 (copy), v4 (copy), images (copy), RankMeta (copy)
                local v6

                for v7, v8 in p3 do
                    local _ = v7 - 1

                    if v8.userId == p1.Player.userId == true then
                        v6 = v8
                        break
                    end

                    v6 = nil
                end

                if not v6 then
                    return nil
                end

                v4(if v6.rankDivision == nil then images.ui.common.placeholders.no_image else RankMeta[v6.rankDivision].image)
            end)
        end))

        return function() -- line: 52
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end, { p1.Player.userId })

    local t1 = {
        Size = UDim2.fromScale(1, 1 / p1.TeamSize - 0.02)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            HorizontalFlex = "SpaceBetween",
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(BWPlayerRender, {
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            ZIndex = 3,
            LayoutOrder = 1,
            FallbackMode = PlayerRenderFallbackMode.NONE,
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            PlayerUserId = p1.Player.userId,
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement(PlayerVoteStroke, {
                Blink = not p1.DidPlayerVote,
                Color = if p1.DidPlayerVote then Color3.fromRGB(42, 113, 52) else ColorUtil.darken(ColorUtil.WHITE, 0.8)
            })
        })
    }
    local v13 = #t4
    local v14 = v3 ~= nil and src.createElement("ImageLabel", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ZIndex = 3,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1.3, 1.3),
        Image = v3,
        ScaleType = Enum.ScaleType.Fit,
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v14 then
        t4[v13 + 1] = v14
    end

    return src.createElement(Empty, t1, t4)
end

return {
    MatchDraftTeamPlayerIcon = src2.new(src)(v2)
}

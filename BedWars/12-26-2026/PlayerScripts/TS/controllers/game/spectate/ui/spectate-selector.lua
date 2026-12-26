-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, PlayerRender = out.Empty, out.PlayerRender
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil

local function v1(p1) -- line: 15
    -- upvalues: Empty (copy), PlayerRender (copy), KnitClient (copy), src (copy), BedwarsImageId (copy), OfflinePlayerUtil (copy), GamePlayerUtil (copy)
    local v2 = if p1.store.Game.spectatingPlayer then OfflinePlayerUtil.getPlayer(p1.store.Game.spectatingPlayer) else nil
    local v3

    for v4, v5 in p1.store.Game.teams do
        local _ = v4 - 1
        local id = v5.id
        local v6 = v2

        if v2 ~= nil then
            v6 = v2.Team

            if v6 ~= nil then
                v6 = v6.Name
            end
        end

        if id == v6 == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.16, 0.13),
        Position = UDim2.fromScale(0.02, 0.7)
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 4.660550458715596
        }),
        (src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder"
        }))
    }
    local v7 = src.createElement("ImageButton", {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.44036697247706424, 1),
        SizeConstraint = "RelativeYY",
        Image = BedwarsImageId.TRIANGLE_ARROW_LEFT,
        ImageTransparency = 0.18,
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 68
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.SpectateController:switchSpectateTargets("prev")
        end
    })

    t2.PreviousPlayer = v7

    local createElement = src.createElement
    local t3 = {
        LayoutOrder = 2,
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(0.07339449541284404, 1)
    }

    t2 = {
        PreviousPlayer = v7,
        t2[1],
        t2[2],
        createElement(Empty, t3)
    }

    local v8 = #t2
    local t4 = {
        LayoutOrder = 3,
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(3.1192660550458715, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left"
        })
    }
    local v9 = #t5
    local t6 = {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 1)
    }
    local t7 = {}
    local v10 = #t7
    local v11 = p1.store.Game.spectatingPlayer ~= nil and src.createElement(PlayerRender, {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        PlayerUserId = p1.store.Game.spectatingPlayer.userId
    })

    if v11 then
        t7[v10 + 1] = v11
    end

    t5[v9 + 1] = src.createElement(Empty, t6, t7)

    local t8 = {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(2.1192660550458715, 1)
    }
    local t9 = {}
    local v12 = #t9
    local t10 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = "LuckiestGuy",
        TextScaled = true,
        RichText = true,
        TextXAlignment = "Left",
        Text = if v2 then GamePlayerUtil.getGamePlayer(v2):getDisplayName() else "Unknown",
        Size = UDim2.fromScale(1, 0.6),
        Position = UDim2.fromScale(0, 0)
    }

    if v3 ~= nil then
        v3 = v3.color
    end

    t10.TextColor3 = if v3 == nil then Color3.fromRGB(255, 255, 255) else v3
    t10.AutoLocalize = false
    t9[v12 + 1] = src.createElement("TextLabel", t10, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.2),
            PaddingBottom = UDim.new(0.1)
        })
    })
    t9[v12 + 2] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = "Roboto",
        TextScaled = true,
        TextXAlignment = "Left",
        TextTransparency = 0.18,
        Text = p1.store.Game.spectatingPlayerLocked and "PLAYER LOCKED" or "CHANGE PLAYER",
        Size = UDim2.fromScale(1, 0.4),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.22),
            PaddingBottom = UDim.new(0.22)
        })
    })
    t5[v9 + 2] = src.createElement(Empty, t8, t9)
    t2[v8 + 1] = src.createElement(Empty, t4, t5)
    t2[v8 + 2] = src.createElement(Empty, {
        LayoutOrder = 4,
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(0.07339449541284404, 1)
    })
    t2.NextPlayer = src.createElement("ImageButton", {
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.44036697247706424, 1),
        SizeConstraint = "RelativeYY",
        Image = BedwarsImageId.TRIANGLE_ARROW_RIGHT,
        ImageTransparency = 0.18,
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 176
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.SpectateController:switchSpectateTargets("next")
        end
    })
    t2[v8 + 3] = src.createElement(Empty, {
        LayoutOrder = 6,
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(0.07339449541284404, 1)
    })
    t2.LockPlayer = src.createElement("ImageButton", {
        LayoutOrder = 7,
        Size = UDim2.fromScale(0.44036697247706424, 1),
        SizeConstraint = "RelativeYY",
        Image = if p1.store.Game.spectatingPlayerLocked then BedwarsImageId.LOCK_SOLID else BedwarsImageId.UNLOCK_SOLID,
        ImageColor3 = if p1.store.Game.spectatingPlayerLocked then Color3.fromRGB(255, 214, 10) else Color3.fromRGB(255, 255, 255),
        ImageTransparency = p1.store.Game.spectatingPlayerLocked and 0 or 0.18,
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 195
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.SpectateController:toggleSpectatePlayerLock()
        end
    })

    return src.createElement("Frame", t1, t2)
end

local v14 = src2.new(src)(v1)

return {
    SpectateSelectorWrapper = function(p2) -- SpectateSelectorWrapper | line: 202
        -- upvalues: src (copy), v14 (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 90
        }, {
            src.createElement(v14, {
                store = p2.store
            })
        })
    end,
    SpectateSelector = v14
}

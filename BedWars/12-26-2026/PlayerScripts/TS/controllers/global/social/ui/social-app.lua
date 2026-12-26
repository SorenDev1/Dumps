-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, WidgetComponent = out.DarkBackground, out.DeviceUtil, out.WidgetComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local LobbyHudLargeButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "lobby-hud", "lobby-hud-large-button").LobbyHudLargeButton
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getEmoteAsset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "emote", "emote-assets").getEmoteAsset
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType

local function v1(p1, p2) -- line: 16
    -- upvalues: Flamework (copy), DarkBackground (copy), DeviceUtil (copy), WidgetComponent (copy), src (copy), LobbyHudLargeButton (copy), BedwarsAppIds (copy), getEmoteAsset (copy), BedwarsImageId (copy), EmoteType (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 20,
        IgnoreGuiInset = not DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local v2 = #t2
    local t3 = {
        Title = "SOCIAL",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.75 or 0.6, DeviceUtil.isSmallScreen() and 0.75 or 0.6)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v3 = #t4
    local v4 = getEmoteAsset(EmoteType.SELFIE)

    if v4 == nil then
        v4 = ""
    end

    local t5 = {
        Icon = v4,
        Text = "Friends",
        OnClick = function() -- line: 54
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.FRIENDS_LIST, {})
        end,
        FrameProps = {
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.5, 1)
        }
    }

    t4[v3 + 1] = src.createElement(LobbyHudLargeButton, t5)
    t4[v3 + 2] = src.createElement(LobbyHudLargeButton, {
        Text = "Verify",
        Icon = BedwarsImageId.XP_BOOST,
        OnClick = function() -- OnClick | line: 65
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.SOCIAL_CONNECTIONS, {})
        end,
        FrameProps = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.5, 1)
        }
    })
    t2[v2 + 1] = src.createElement(WidgetComponent, t3, t4)

    return src.createFragment({
        SocialApp = src.createElement("ScreenGui", t1, t2)
    })
end

local v5 = src2.new(src)(v1)

return {
    SocialApp = src3.connect(function(_, p4) -- line: 79
        local t6 = {}

        for v6, v7 in p4 do
            t6[v6] = v7
        end

        return t6
    end)(v5)
}

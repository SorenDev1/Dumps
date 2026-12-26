-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, EmptyButton, SlideIn = out.ColorUtil, out.Empty, out.EmptyButton, out.SlideIn
local AudioManager, UILayers = out.AudioManager, out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CustomMatchTabButton = RuntimeLib.import(script, script.Parent, "custom-match-tab-button").CustomMatchTabButton
local CustomMatchAppTab = RuntimeLib.import(script, script.Parent, "custom-match-tabs").CustomMatchAppTab
local CreateMatchTab = RuntimeLib.import(script, script.Parent, "tabs", "create-match", "create-match-tab").CreateMatchTab
local CustomMatchesHomeTab = RuntimeLib.import(script, script.Parent, "tabs", "home", "custom-matches-home-tab").CustomMatchesHomeTab
local CustomMapsBrowser = RuntimeLib.import(script, script.Parent, "tabs", "map-browser", "custom-maps-browser").CustomMapsBrowser
local ServerBrowser = RuntimeLib.import(script, script.Parent, "tabs", "server-browser", "server-browser").ServerBrowser
local t1 = {
    {
        text = "HOME",
        layoutOrder = 1,
        value = CustomMatchAppTab.HOME
    },
    {
        text = "LIVE GAMES",
        layoutOrder = 2,
        value = CustomMatchAppTab.GAME_BROWSER
    },
    {
        text = "BROWSE MAPS",
        layoutOrder = 3,
        value = CustomMatchAppTab.MAP_BROWSER
    }
}

local function v1(p1, p2) -- line: 37
    -- upvalues: Flamework (copy), ColorUtil (copy), Empty (copy), EmptyButton (copy), SlideIn (copy), AudioManager (copy), UILayers (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), BedwarsAppIds (copy), GameSound (copy), CustomMatchTabButton (copy), CustomMatchAppTab (copy), CreateMatchTab (copy), CustomMatchesHomeTab (copy), CustomMapsBrowser (copy), ServerBrowser (copy), t1 (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2, v3 = useState(CustomMatchAppTab.HOME)
    local v4, v5 = useState(false)

    local function v6() -- line: 42
        -- upvalues: Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CUSTOM_MATCHES)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.LOBBY_PLAY_MENU_APP, {})
        AudioManager:playAudio(GameSound.UI_CLOSE_2)
    end

    local t2 = {}
    local t3 = {}

    for v7, v8 in FullScreenMenuBackgroundPresets.BACKGROUND_BLUR_PRESET do
        t3[v7] = v8
    end

    t3.OnClick = v6
    t2.Background = t3
    t2.BackButton = {
        OnClick = v6
    }
    t2.ExitButton = {
        OnClick = function() -- OnClick | line: 58
            -- upvalues: Flamework (copy), UILayers (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
        end
    }

    local t4 = {}
    local v9 = #t4
    local t5 = {
        MenuInputShield = src.createElement(EmptyButton, {
            ZIndex = 0,
            Size = UDim2.fromScale(1, 0.85),
            Position = UDim2.fromScale(0, 0.075)
        })
    }
    local _ = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 0.125),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.075),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    }
    local t7 = {}
    local _ = #t7
    local t8 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t9 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    }
    local v10 = #t9
    local t10 = {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromScale(0.225, 0.5)
    }
    local v11

    if v2 == CustomMatchAppTab.HOME then
        v11 = "CUSTOM MATCH"
    else
        for v12, v13 in t1 do
            local _ = v12 - 1

            if v13.value == v2 == true then
                v11 = v13
                break
            end

            v11 = nil
        end

        if v11 ~= nil then
            v11 = v11.text
        end

        if v11 == nil then
            v11 = "CREATE A GAME"
        end
    end

    t10.Text = v11
    t10.TextColor3 = ColorUtil.WHITE
    t10.TextXAlignment = Enum.TextXAlignment.Left
    t10.TextYAlignment = Enum.TextYAlignment.Center
    t10.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t10.TextScaled = true
    t10.BackgroundTransparency = 1
    t10.TextTransparency = 0
    t9.HeaderTitle = src.createElement("TextLabel", t10, {
        src.createElement("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 0.75)
            })
        })
    })

    local t11 = {
        Size = UDim2.fromScale(0.5, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t12 = {
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.new(0, 3, 0.9, 0),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.5, 0.6),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        })
    }
    local v14 = #t12

    local function v15(p3) -- line: 157
        -- upvalues: v2 (copy), v3 (copy), v5 (copy), ColorUtil (copy), AudioManager (copy), src (copy), GameSound (copy), CustomMatchTabButton (copy), t1 (copy)
        return src.createElement(CustomMatchTabButton, {
            Size = UDim2.fromScale(1 / (#t1 / 3) * 0.265, 0.6),
            Text = p3.text,
            TextColor3 = ColorUtil.WHITE,
            BackgroundColor3 = ColorUtil.BLACK,
            Selected = p3.value == v2,
            LayoutOrder = p3.layoutOrder,
            OnClick = function() -- OnClick | line: 165
                -- upvalues: p3 (copy), v3 (copy), v5 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
                v3(p3.value)
                v5(false)
            end
        })
    end

    local v17 = table.create(#t1)

    for v18, v19 in t1 do
        v17[v18] = v15(v19, v18 - 1, t1)
    end

    local t14 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalFlex = Enum.UIFlexAlignment.SpaceEvenly
        })
    }
    local v20 = #t15

    for v21, v22 in v17 do
        t15[v20 + v21] = v22
    end

    t12[v14 + 1] = src.createElement(Empty, t14, t15)
    t12[v14 + 2] = src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.new(0, 3, 0.9, 0),
        Position = UDim2.fromScale(1, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.5, 0.6),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    })
    t9[v10 + 1] = src.createElement(Empty, t11, t12)
    t9[v10 + 2] = src.createElement(Empty, {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -25, 0.5, 0),
        Size = UDim2.fromScale(0.2, 0.8)
    }, {
        src.createElement(CustomMatchTabButton, {
            Text = "CREATE A GAME",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 0.65),
            BackgroundColor3 = Color3.fromRGB(99, 255, 143),
            TextColor3 = Color3.fromRGB(99, 255, 143),
            OnClick = function() -- OnClick | line: 220
                -- upvalues: v3 (copy), v5 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
                v5(true)
                v3(nil)
            end
        })
    })
    t7.HeaderContainer = src.createElement(Empty, t8, t9)
    t5.Header = src.createElement(Empty, t6, t7)

    local v24 = not v4

    if v24 then
        local t18 = {}
        local v25 = #t18
        local v26 = v2 == CustomMatchAppTab.HOME and src.createElement(CustomMatchesHomeTab, {
            SetTab = v3,
            OnCreateMatch = function(...) -- OnCreateMatch | line: 235
                -- upvalues: p1 (copy)
                local t20 = { ... }

                return p1.OnCreateMatch(unpack(t20))
            end,
            OnJoinMatch = p1.OnJoinMatch
        })

        if v26 then
            t18[v25 + 1] = v26
        end

        local v27 = #t18
        local v28 = v2 == CustomMatchAppTab.MAP_BROWSER and src.createElement(CustomMapsBrowser)

        if v28 then
            t18[v27 + 1] = v28
        end

        local v29 = #t18
        local v30 = v2 == CustomMatchAppTab.GAME_BROWSER and src.createElement(ServerBrowser)

        if v30 then
            t18[v29 + 1] = v30
        end

        v24 = src.createFragment(t18)
    end

    local t21 = {
        Size = UDim2.fromScale(0.9, 0.73),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.195)
    }
    local t22 = {}
    local v31 = #t22

    if v24 then
        t22[v31 + 1] = v24
    end

    local v32 = #t22

    v4 = v4 and src.createElement(CreateMatchTab, {
        OnCreateMatch = function(...) -- OnCreateMatch | line: 268
            -- upvalues: p1 (copy)
            local t24 = { ... }

            return p1.OnCreateMatch(unpack(t24))
        end,
        MapSaves = p1.mapSaves
    })

    if v4 then
        t22[v32 + 1] = v4
    end

    t5.Body = src.createElement(Empty, t21, t22)
    t4[v9 + 1] = src.createElement(SlideIn, {}, t5)

    return src.createElement(FullScreenMenu, t2, t4)
end

local v33 = src2.new(src)(v1)

return {
    CustomMatchesApp = src3.connect(function(p4, p5) -- line: 282
        local t25 = {}

        for v34, v35 in p5 do
            t25[v34] = v35
        end

        t25.mapSaves = p4.CustomMatch.mapSaves

        return t25
    end)(v33)
}

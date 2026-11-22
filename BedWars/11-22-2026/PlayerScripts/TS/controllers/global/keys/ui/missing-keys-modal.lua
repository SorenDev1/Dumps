-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Countdown, DarkBackground = out.AutoSizedText, out.ColorUtil, out.Countdown, out.DarkBackground
local DeviceUtil, Empty, IconButton, Padding = out.DeviceUtil, out.Empty, out.IconButton, out.Padding
local ResetTime, ScaleComponent, SlideIn, AudioManager = out.ResetTime, out.ScaleComponent, out.SlideIn, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KeyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keys", "key-meta").KeyMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 25
    -- upvalues: Flamework (copy), AutoSizedText (copy), ColorUtil (copy), Countdown (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), Padding (copy), ResetTime (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), src (copy), QueueMeta (copy), BedwarsImageId (copy), KeyMeta (copy), GameSound (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = UDim2.fromOffset(820, 400)
    local v3 = QueueMeta[p1.QueueType]

    local function v4() -- line: 30
        -- upvalues: Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MissingKeyModal")
    end

    useEffect(function() -- line: 33
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)
    end, {})

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = "MissingKeyModal",
            ImageButtonProps = {
                ZIndex = 0
            },
            OnClick = function() -- OnClick | line: 47
                -- upvalues: Flamework (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLOSE_2)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MissingKeyModal")

                return true
            end
        })
    }
    local v5 = #t2
    local t3 = {}
    local v6 = #t3
    local t4 = {
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Size = v2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#333333")
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.6,
            MaximumSize = Vector2.new(v2.X.Offset * 1.2, v2.Y.Offset * 1.2),
            ScreenPadding = Vector2.new(45, 45)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0, 28)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0, 16)
        }),
        src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, 28)
        }, {
            src.createElement(AutoSizedText, {
                Text = "MISSING KEYS ",
                TextSize = 28,
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.SourceSansBold
            }),
            src.createElement(IconButton, {
                Size = UDim2.new(0, 28, 0, 28),
                Image = BedwarsImageId.X,
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                OnClick = function() -- OnClick | line: 97
                    -- upvalues: Flamework (copy), AudioManager (copy), GameSound (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MissingKeyModal")
                    AudioManager:playAudio(GameSound.UI_CLOSE_2)
                end
            })
        })
    }
    local v7 = #t5
    local MissingKeys = p1.MissingKeys

    local function v8(p3) -- line: 106
        -- upvalues: p1 (copy), AutoSizedText (copy), ColorUtil (copy), Countdown (copy), Empty (copy), ResetTime (copy), src (copy), KeyMeta (copy), Theme (copy)
        local v9 = KeyMeta[p3.keyType]
        local v10 = p1.KeysData[p3.keyType]
        local v11 = if v10 == nil then v10 else v10.amount

        if v11 == nil then
            v11 = 0
        end

        local v12 = p3.amount <= v11

        if v10 ~= nil then
            v10 = v10.keyRegenStartTime
        end

        local v13 = if v10 == 0 then v10 elseif v10 == v10 then v10 and v9.keyRegen else v10
        local v14 = if v13 ~= 0 and v13 == v13 and v13 then ResetTime.new(v10):getNextResetTime(v9.keyRegen.cooldown) else nil
        local v15 = v14 ~= nil

        if v15 then
            local t6 = {
                EndTime = v14
            }
            local keyRegen = v9.keyRegen

            if keyRegen ~= nil then
                keyRegen = keyRegen.amountPerRegen
            end

            t6.PreText = "<b>(+" .. tostring(keyRegen) .. " Key In: </b>"
            t6.PostText = "<b>)</b>"
            t6.TextLabel = {
                Size = UDim2.fromScale(0.45, 0.9),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = Color3.fromRGB(250, 254, 16)
            }
            t6.CountdownConfig = {
                days = false
            }
            v15 = src.createElement(Countdown, t6)
        end

        local t7 = {
            Size = UDim2.new(1, 0, 0, 20)
        }
        local t9 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center"
            }),
            src.createElement(AutoSizedText, {
                TextSize = 20,
                Text = "🔑  " .. v9.name .. ": ",
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.SourceSansBold
            }),
            src.createElement(AutoSizedText, {
                TextSize = 20,
                Text = tostring(v11) .. " / " .. tostring(p3.amount) .. "    ",
                Font = Enum.Font.SourceSansBold,
                TextColor3 = if v12 then Theme.mcGreen else Theme.mcRed
            })
        }
        local v19 = #t9

        if v15 then
            t9[v19 + 1] = v15
        end

        return src.createElement(Empty, t7, t9)
    end

    local v20 = table.create(#MissingKeys)

    for v21, v22 in MissingKeys do
        v20[v21] = v8(v22, v21 - 1, MissingKeys)
    end

    local t10 = {
        Size = UDim2.fromScale(1, 0.9)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, 6)
        }),
        src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, 20)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal"
            }),
            src.createElement(AutoSizedText, {
                Text = "You don't have enough keys to queue for: ",
                TextSize = 20,
                Font = Enum.Font.SourceSans
            }),
            src.createElement(AutoSizedText, {
                TextSize = 20,
                Text = v3.title .. " ",
                Font = Enum.Font.SourceSansBold,
                TextColor3 = Color3.fromHex("89FFD4")
            })
        })
    }
    local v23 = #t11

    for v24, v25 in v20 do
        t11[v23 + v24] = v25
    end

    t5[v7 + 1] = src.createElement(Empty, t10, t11)
    t3[v6 + 1] = src.createElement("ImageButton", t4, t5)
    t2[v5 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

local v26 = src2.new(src)(v1)

return {
    MissingKeysModal = src3.connect(function(p4, p5) -- line: 226
        local t12 = {}

        for v27, v28 in p5 do
            t12[v27] = v28
        end

        t12.KeysData = p4.Keys.keysData

        return t12
    end)(v26)
}

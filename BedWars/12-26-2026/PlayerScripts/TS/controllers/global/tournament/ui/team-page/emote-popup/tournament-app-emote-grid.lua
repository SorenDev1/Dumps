-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, ElementGrid, GridElement = out.AudioCategory, out.ColorUtil, out.ElementGrid, out.GridElement
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 17
    -- upvalues: AudioCategory (copy), ColorUtil (copy), ElementGrid (copy), GridElement (copy), AudioManager (copy), src (copy), ClientStore (copy), EmoteMeta (copy), EmoteType (copy), LockerTab (copy), GameSound (copy), Theme (copy)
    local useState, _, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local emotes = ClientStore:getState().Locker.emotes
    local v2, v3 = useState(EmoteType.NONE)
    local _ = ClientStore:getState().Tournament.myTeamId

    local function v4(p3) -- line: 26
        -- upvalues: EmoteMeta (copy), EmoteType (copy), LockerTab (copy)
        local v5 = EmoteMeta[p3]

        if p3 == EmoteType.NONE or not v5 or v5.disabled or v5.animation then
            return nil
        end

        local t1 = {
            name = v5.name
        }
        local image = v5.image

        t1.imageId = if image == nil then "" else image
        t1.itemEnum = p3
        t1.lockerTab = LockerTab.EMOTES

        return t1
    end

    local t2 = {}
    local n1 = 0

    for v6, v7 in emotes do
        local v8 = v4(v7, v6 - 1, emotes)

        if v8 ~= nil then
            n1 += 1
            t2[n1] = v8
        end
    end

    local function v9(p4, p5) -- line: 66
        if string.lower(p4.name) == "none" then
            return true
        end

        if string.lower(p5.name) == "none" then
            return false
        end

        return p4.name < p5.name
    end

    table.sort(t2, v9)

    local v10 = {}
    local v11 = useMemo(function() -- line: 77
        -- upvalues: v3 (copy), t2 (copy), v10 (ref), AudioCategory (copy), ElementGrid (copy), GridElement (copy), AudioManager (copy), src (copy), EmoteMeta (copy), GameSound (copy)
        local function v12(p6) -- line: 79
            return {
                id = p6.itemEnum,
                imageId = p6.imageId,
                alt = p6.name
            }
        end

        local v14 = table.create(#t2)

        for v15, v16 in t2 do
            local _ = v15 - 1

            v14[v15] = {
                id = v16.itemEnum,
                imageId = v16.imageId,
                alt = v16.name
            }
        end

        v10 = v14

        local v17 = v10

        local function v18(p7, p8) -- line: 97
            -- upvalues: v3 (copy), AudioCategory (copy), GridElement (copy), AudioManager (copy), src (copy), EmoteMeta (copy), GameSound (copy)
            local v19 = EmoteMeta[p7.id]
            local _ = v19 and v19.animation ~= nil

            return src.createElement(GridElement, {
                CurrentIndex = 0,
                Index = p8,
                Image = p7.imageId,
                TextElement = {
                    Text = p7.alt
                },
                OnClick = function() -- OnClick | line: 108
                    -- upvalues: p7 (copy), v3 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                    local id = p7.id

                    if id ~= "" and id then
                        AudioManager:playAudio(GameSound.ARMOR_EQUIP, {
                            category = AudioCategory.UI
                        })
                        v3(p7.id)
                    end
                end
            })
        end

        local v21 = table.create(#v17)

        for v22, v23 in v17 do
            v21[v22] = v18(v23, v22 - 1, v17)
        end

        local t4 = {
            ElementSize = UDim2.new(0.187, 0, 0, 90),
            ScrollingFrameProps = {
                ScrollBarThickness = 4,
                Size = UDim2.new(1, 0, 0.8, 0),
                Position = UDim2.fromOffset(0, 0),
                ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
            },
            UIPaddingProps = {
                PaddingTop = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 0),
                PaddingLeft = UDim.new(0, 32),
                PaddingBottom = UDim.new(0, 2)
            },
            UIGridLayoutProps = {
                CellSize = UDim2.new(0.15, 0, 0, 100)
            }
        }
        local t5 = {}
        local v24 = #t5

        for v25, v26 in v21 do
            t5[v24 + v25] = v26
        end

        return src.createFragment({
            EmoteElementGrid = src.createElement(ElementGrid, t4, t5)
        })
    end, {})

    return src.createFragment({
        Items = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 4,
            Size = UDim2.fromScale(1, 1),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            v11,
            ConfirmButton = src.createElement("TextButton", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.9),
                Size = UDim2.fromScale(0.3, 0.1),
                BackgroundColor3 = Theme.backgroundSuccess,
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                TextColor3 = ColorUtil.WHITE,
                Font = "Roboto",
                Text = "<b>Set Icon</b>",
                TextXAlignment = "Center",
                TextScaled = true,
                RichText = true,
                [src.Event.Activated] = function() -- line: 174
                    -- upvalues: p1 (copy), v2 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.UI_CLICK)
                    p1.onSetIcon(v2)
                    p1.onClose()
                end,
                ZIndex = 4
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.15, 0),
                    PaddingBottom = UDim.new(0.15, 0),
                    PaddingLeft = UDim.new(0.1, 0),
                    PaddingRight = UDim.new(0.1, 0)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                })
            })
        })
    })
end

return {
    TournamentAppEmoteGrid = src2.new(src)(v1)
}

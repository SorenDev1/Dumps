-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, Empty, AudioManager = out.AudioCategory, out.ColorUtil, out.Empty, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local MurderGameRole = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murder-game-roles").MurderGameRole
local MurderGameConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderGameConstants
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 19
    -- upvalues: AudioCategory (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), v1 (copy), make (copy), src (copy), Players (copy), TweenService (copy), MurderGameRole (copy), MurderGameConstants (copy), GameSound (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5 = src.createRef()

    useEffect(function() -- line: 25
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v5 (copy), AudioCategory (copy), AudioManager (copy), make (copy), TweenService (copy), MurderGameRole (copy), MurderGameConstants (copy), GameSound (copy), Theme (copy)
        local v6 = v3:getValue()
        local v7 = v4:getValue()
        local v8 = v5:getValue()

        if not (v6 and v7 and v8) then
            return nil
        end

        local v9 = make("CanvasGroup", {
            GroupTransparency = 1,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.2, 0.2),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.3),
            BackgroundColor3 = Theme.Gray,
            Parent = v8,
            Children = {
                v6,
                make("UIPadding", {
                    PaddingBottom = UDim.new(0, 8),
                    PaddingTop = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8)
                }),
                make("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                })
            }
        })
        local v10 = make("CanvasGroup", {
            GroupTransparency = 1,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.2, 0.2),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.Gray,
            Parent = v8,
            Children = {
                v7,
                make("UIPadding", {
                    PaddingBottom = UDim.new(0, 8),
                    PaddingTop = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8)
                }),
                make("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                })
            }
        })

        TweenService:Create(v9, TweenInfo.new(0.6), {
            GroupTransparency = 0,
            Position = UDim2.fromScale(0.5, 0.2)
        }):Play()

        if p1.Role == MurderGameRole.CIVILIAN or MurderGameRole.SHERIFF then
            AudioManager:playAudio(GameSound.INFECTED_INITIAL_SPREAD, {
                category = AudioCategory.UI
            })
        else
            AudioManager:playAudio(GameSound.CLUE_DISCOVERED, {
                category = AudioCategory.UI
            })
        end

        task.delay(1, function() -- line: 84
            -- upvalues: v10 (copy), TweenService (copy)
            TweenService:Create(v10, TweenInfo.new(0.6), {
                GroupTransparency = 0,
                Position = UDim2.fromScale(0.5, 0.45)
            }):Play()
        end)
        task.delay(MurderGameConstants.ROLE_REVEAL_DISPLAY_DURATION - 0.5, function() -- line: 91
            -- upvalues: v9 (copy), v10 (copy), TweenService (copy)
            TweenService:Create(v9, TweenInfo.new(0.4), {
                GroupTransparency = 1
            }):Play()
            TweenService:Create(v10, TweenInfo.new(0.4), {
                GroupTransparency = 1
            }):Play()
        end)
    end, {})

    local t2 = {
        DisplayOrder = 10,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        [src.Ref] = v5
    }
    local t3 = {
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1),
            [src.Ref] = v3
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement("TextLabel", {
                Text = "<b>YOU ARE A</b>",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.9, 0.25),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.9, 0),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Text = "<b>" .. string.upper(p1.Role) .. "</b>",
                TextColor3 = MurderGameConstants:getRoleColor(p1.Role)
            })
        })
    }
    local v11 = #t3
    local v12 = v1.values(MurderGameConstants.ROLE_INSTRUCTIONS[p1.Role])

    local function v13(p3) -- line: 145
        -- upvalues: ColorUtil (copy), src (copy)
        return src.createElement("TextLabel", {
            TextXAlignment = "Center",
            TextTransparency = 0.2,
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.9, 0.15),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = "<b>- " .. p3 .. "</b>",
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    end

    local v15 = table.create(#v12)

    for v16, v17 in v12 do
        v15[v16] = v13(v17, v16 - 1, v12)
    end

    local t4 = {
        Size = UDim2.fromScale(1, 1),
        [src.Ref] = v4
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement("TextLabel", {
            Text = "<b>INSTRUCTIONS:</b>",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.9, 0.2),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v18 = #t5

    for v19, v20 in v15 do
        t5[v18 + v19] = v20
    end

    t5[#t5 + 1] = src.createElement("TextLabel", {
        TextXAlignment = "Center",
        TextTransparency = 0.2,
        TextScaled = true,
        RichText = true,
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.fromScale(0.9, 0.15),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Text = "<b>- <font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">There " .. (if #Players:GetPlayers() >= 8 then "are " .. tostring(2) .. " murderers" else "is " .. tostring(1) .. " murderer") .. "</font> 🗡️</b>",
        TextColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 16
        })
    })
    t3[v11 + 1] = src.createElement(Empty, t4, t5)

    return src.createFragment({
        MurdererRoleReveal = src.createElement("ScreenGui", t2, t3)
    })
end

return {
    MurdererRoleReveal = src2.new(src)(v2)
}

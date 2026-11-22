-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DropdownComponent, Empty, TextInputComponent = out.DropdownComponent, out.Empty, out.TextInputComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ServerBrowserConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "server-browser", "server-browser-constants").ServerBrowserConstants
local LiveServerVisibilityMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "server-browser", "server-browser-types").LiveServerVisibilityMode
local v2 = v1.values(LiveServerVisibilityMode)

local function v3(p1) -- line: 15
    return {
        text = string.upper(p1),
        value = p1
    }
end

local v4 = table.create(#v2)

for v5, v6 in v2 do
    local _ = v5 - 1

    v4[v5] = {
        text = string.upper(v6),
        value = v6
    }
end

local v7 = v1.values(QueueType)

local function v8(p2) -- line: 29
    -- upvalues: getQueueMeta (copy)
    local v9 = getQueueMeta(p2)

    return if v9.disableInCustom ~= true then {
        text = v9.title,
        value = p2
    } else nil
end

local t1 = {}
local n1 = 0

for v10, v11 in v7 do
    local _ = v10 - 1
    local v12 = getQueueMeta(v11)
    local t2 = if v12.disableInCustom == true then nil else {
        text = v12.title,
        value = v11
    }

    if t2 ~= nil then
        n1 += 1
        t1[n1] = t2
    end
end

local function v13(p3, p4) -- line: 50
    return p3.text < p4.text
end

table.sort(t1, v13)

local function v14(p5) -- line: 55
    -- upvalues: DropdownComponent (copy), Empty (copy), TextInputComponent (copy), src (copy), getQueueMeta (copy), ServerBrowserConstants (copy), v4 (copy), t1 (copy)
    local t3 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        ZIndex = 1000,
        Size = UDim2.new(1, 0, 0, 42)
    }
    local FrameProps = p5.FrameProps

    if FrameProps then
        for v15, v16 in FrameProps do
            t3[v15] = v16
        end
    end

    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            ZIndex = 1000,
            Size = UDim2.new(0.17, 0, 1, 0)
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "<b>VISIBILITY</b>",
                RichText = true,
                TextTransparency = 0.1,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 14),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Roboto
            }),
            src.createElement(DropdownComponent, {
                MaxItemsPerDisplay = 8,
                ExtraButtonWidth = 100,
                Size = UDim2.new(1, 0, 0, 28),
                Position = UDim2.new(0, 0, 0, 20),
                DefaultItem = v4[2],
                Items = v4,
                OnItemSelected = function(p6) -- OnItemSelected | line: 95
                    -- upvalues: p5 (copy)
                    local t6 = {}

                    for v19, v20 in p5.GameInfo do
                        t6[v19] = v20
                    end

                    t6.visibilityMode = p6
                    p5.SetGameInfo(t6)
                end
            })
        })
    }
    local v21 = #t7
    local v22 = p5.SubTab == "official_maps" and src.createFragment({
        SelectGamemodeSection = src.createElement(Empty, {
            ZIndex = 2,
            LayoutOrder = 2,
            Size = UDim2.new(0.29, 0, 1, 0)
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "<b>SELECT A GAMEMODE</b>",
                RichText = true,
                TextTransparency = 0.1,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 14),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Roboto
            }),
            GamemodeDropdown = src.createElement(DropdownComponent, {
                MaxItemsPerDisplay = 8,
                Size = UDim2.new(1, 0, 0, 28),
                Position = UDim2.fromOffset(0, 22),
                DefaultItem = {
                    text = p5.SelectedGamemode.metadata.title,
                    value = p5.SelectedGamemode.metadata.title
                },
                Items = t1,
                OnItemSelected = function(p7) -- OnItemSelected | line: 135
                    -- upvalues: p5 (copy), getQueueMeta (copy)
                    local v23 = getQueueMeta(p7)

                    if not v23 then
                        return nil
                    end

                    p5.SetSelectedGamemode({
                        queueType = p7,
                        metadata = v23
                    })
                end
            })
        })
    })

    if v22 then
        t7[v21 + 1] = v22
    end

    local v24 = #t7
    local t12 = {
        LayoutOrder = 3,
        Size = UDim2.new(p5.SubTab == "official_maps" and 0.48 or 0.77, 0, 1, 0)
    }
    local t13 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "<b>GAME NAME</b>",
            RichText = true,
            TextTransparency = 0.1,
            TextSize = 14,
            Size = UDim2.new(1, 0, 0, 14),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Enum.Font.Roboto
        })
    }
    local v25 = #t13
    local t14 = {}
    local t15 = {
        PlaceholderText = "",
        Position = UDim2.new(0, 0, 0, 20),
        Size = UDim2.new(1, 0, 0, 28)
    }
    local GameInfo = p5.GameInfo

    t15.Text = if GameInfo ~= nil then GameInfo.title else GameInfo
    t15.TextXAlignment = Enum.TextXAlignment.Left
    t15.ClearTextOnFocus = false
    t14.TextBox = t15
    t14.ClearTextOnEnter = false

    t14.OnFocusLost = function(p8) -- line: 188
        -- upvalues: p5 (copy)
        local t16 = {}

        for v26, v27 in p5.GameInfo do
            t16[v26] = v27
        end

        t16.title = p8

        return p5.SetGameInfo(t16)
    end

    t14.MaxCharacters = ServerBrowserConstants.GAME_NAME_MAX_CHARS
    t14[src.Ref] = p5.GameNameTextBoxRef
    t13[v25 + 1] = src.createElement(TextInputComponent, t14)
    t7[v24 + 1] = src.createElement(Empty, t12, t13)

    return src.createFragment({
        CreateMatchGameSettings = src.createElement("Frame", t3, t7)
    })
end

return {
    CreateMatchGameSettings = src2.new(src)(v14)
}

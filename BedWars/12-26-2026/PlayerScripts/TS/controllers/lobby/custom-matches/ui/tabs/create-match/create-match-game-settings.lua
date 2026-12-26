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

local v5 = table.create(#v2)

for v6, v7 in v2 do
    local _ = v6 - 1

    v5[v6] = {
        text = string.upper(v7),
        value = v7
    }
end

local v8 = v1.values(QueueType)

local function v9(p2) -- line: 29
    -- upvalues: getQueueMeta (copy)
    local v10 = getQueueMeta(p2)

    return if v10.disableInCustom ~= true then {
        text = v10.title,
        value = p2
    } else nil
end

local t1 = {}
local n1 = 0

for v11, v12 in v8 do
    local _ = v11 - 1
    local v13 = getQueueMeta(v12)
    local t2 = if v13.disableInCustom == true then nil else {
        text = v13.title,
        value = v12
    }

    if t2 ~= nil then
        n1 += 1
        t1[n1] = t2
    end
end

local function v14(p3, p4) -- line: 50
    return p3.text < p4.text
end

table.sort(t1, v14)

local function v15(p5) -- line: 55
    -- upvalues: DropdownComponent (copy), Empty (copy), TextInputComponent (copy), src (copy), getQueueMeta (copy), ServerBrowserConstants (copy), v5 (copy), t1 (copy)
    local t3 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        ZIndex = 1000,
        Size = UDim2.new(1, 0, 0, 42)
    }
    local FrameProps = p5.FrameProps

    if FrameProps then
        for v16, v17 in FrameProps do
            t3[v16] = v17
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
                DefaultItem = v5[2],
                Items = v5,
                OnItemSelected = function(p6) -- OnItemSelected | line: 95
                    -- upvalues: p5 (copy)
                    local t6 = {}

                    for v20, v21 in p5.GameInfo do
                        t6[v20] = v21
                    end

                    t6.visibilityMode = p6
                    p5.SetGameInfo(t6)
                end
            })
        })
    }
    local v22 = #t7
    local v23 = p5.SubTab == "official_maps" and src.createFragment({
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
                    local v24 = getQueueMeta(p7)

                    if not v24 then
                        return nil
                    end

                    p5.SetSelectedGamemode({
                        queueType = p7,
                        metadata = v24
                    })
                end
            })
        })
    })

    if v23 then
        t7[v22 + 1] = v23
    end

    local v25 = #t7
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
    local v26 = #t13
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

        for v27, v28 in p5.GameInfo do
            t16[v27] = v28
        end

        t16.title = p8

        return p5.SetGameInfo(t16)
    end

    t14.MaxCharacters = ServerBrowserConstants.GAME_NAME_MAX_CHARS
    t14[src.Ref] = p5.GameNameTextBoxRef
    t13[v26 + 1] = src.createElement(TextInputComponent, t14)
    t7[v25 + 1] = src.createElement(Empty, t12, t13)

    return src.createFragment({
        CreateMatchGameSettings = src.createElement("Frame", t3, t7)
    })
end

return {
    CreateMatchGameSettings = src2.new(src)(v15)
}

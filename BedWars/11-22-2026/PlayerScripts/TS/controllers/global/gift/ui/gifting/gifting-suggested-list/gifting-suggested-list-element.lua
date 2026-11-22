-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, PlayerRender, AudioManager = out.ColorUtil, out.PlayerRender, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, _) -- line: 11
    -- upvalues: ColorUtil (copy), PlayerRender (copy), AudioManager (copy), src (copy), GameSound (copy), Theme (copy)
    local t1 = {
        Size = UDim2.new(0.95, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.backgroundSecondary,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 17
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            p1.SetSelectedUser(p1.OfflineDisplayPlayer)
        end
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        src.createElement(PlayerRender, {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromOffset(32, 32),
            PlayerUserId = p1.OfflineDisplayPlayer.userId
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            })
        })
    }
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, -42, 0, 32)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            LayoutOrder = 1,
            AutoLocalize = false,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0.6, 0),
            Text = "@" .. p1.OfflineDisplayPlayer.name,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
    }
    local v2 = #t4
    local v3 = p1.OfflineDisplayPlayer.displayName ~= "" and src.createElement("TextLabel", {
        TextScaled = true,
        LayoutOrder = 1,
        AutoLocalize = false,
        BackgroundTransparency = 1,
        TextTransparency = 0.3,
        Size = UDim2.new(1, 0, 0.4, 0),
        Text = p1.OfflineDisplayPlayer.displayName,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 14
        })
    })

    if v3 then
        t4[v2 + 1] = v3
    end

    t2.FriendNameInfo = src.createElement("Frame", t3, t4)

    return src.createElement("ImageButton", t1, t2)
end

return {
    GiftingSuggestedListElement = src2.new(src)(v1)
}

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1) -- line: 9
    -- upvalues: ColorUtil (copy), AudioManager (copy), src (copy), GameSound (copy)
    local v2 = p1.Tab == p1.ActiveTab
    local t1 = {
        Size = p1.Size,
        Text = p1.Text,
        BackgroundColor3 = if v2 then ColorUtil.darken(p1.BackgroundColor3, 0.75) else p1.BackgroundColor3,
        BorderSizePixel = 0,
        TextColor3 = p1.TextColor3,
        TextTransparency = v2 and 0 or 0.3,
        ClipsDescendants = true,
        [src.Event.Activated] = function() -- line: 19
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            p1.SetTab(p1.Tab)
            AudioManager:playAudio(GameSound.UI_CLICK)
        end,
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
    }
    local v3 = #t2
    local v4 = v2 and src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 2),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = ColorUtil.WHITE
    })

    if v4 then
        t2[v3 + 1] = v4
    end

    return src.createFragment({
        ClanAuctionSubTabButton = src.createElement("TextButton", t1, t2)
    })
end

return {
    ClanAuctionSubTabButton = src2.new(src)(v1)
}

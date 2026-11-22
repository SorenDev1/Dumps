-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, AudioManager = out.Button, out.ColorUtil, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local teamBuffMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "snake-shrine-buff", "team-buff-meta").teamBuffMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1) -- line: 13
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), src (copy), teamBuffMeta (copy), BedwarsImageId (copy), GameSound (copy)
    local v2 = teamBuffMeta[p1.TeamBuffType]
    local v3 = p1.TeamBuffType == p1.SelectedBuff
    local v4 = DeviceUtil.isSmallScreen()
    local t1 = {
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 0, 46),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = v3 and 0.6 or 0.3,
        OnClick = function() -- OnClick | line: 21
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            if p1.OnClickedBuff then
                p1.OnClickedBuff(p1.TeamBuffType)
                AudioManager:playAudio(GameSound.UI_CLICK)
            end
        end
    }
    local t2 = {}
    local v5 = #t2
    local v6 = v3 and src.createElement("UIStroke", {
        Thickness = 2,
        Color = Color3.fromHex("#89f692")
    })

    if v6 then
        t2[v5 + 1] = v6
    end

    local v7 = #t2
    local t4 = {
        Position = UDim2.fromScale(-0.05, -0.3)
    }
    local image = v2.image

    t4.Image = if image == nil then BedwarsImageId.SNAKE_ICON else image
    t4.BackgroundTransparency = 1
    t4.BackgroundColor3 = ColorUtil.BLACK
    t4.BorderSizePixel = 0
    t4.Size = UDim2.fromScale(0.3, 1.6)
    t4.SizeConstraint = Enum.SizeConstraint.RelativeXY
    t4.ScaleType = Enum.ScaleType.Crop
    t4.LayoutOrder = 1
    t2.BlessingIcon = src.createElement("ImageLabel", t4)
    t2[v7 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        LayoutOrder = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.85, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        TextColor3 = if v3 then Color3.fromHex("#89f692") else ColorUtil.WHITE,
        Text = v2.displayName,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = v4 and 12 or 18
        })
    })

    return src.createElement(Button, t1, t2)
end

return {
    SnakeShrineUpgradeFrame = src2.new(src)(v1)
}

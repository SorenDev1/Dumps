-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, TooltipContainer = out.AutoSizedText, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local LuckyBlockRotationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "rotation", "lucky-block-rotation-util").LuckyBlockRotationUtil
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent, "top-bar-card").TopBarCard

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoSizedText (copy), TooltipContainer (copy), src (copy), Workspace (copy), LuckyBlockRotationUtil (copy), TopBarCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState("")
    local v4, v5 = useState("Lucky Blocks")

    useEffect(function() -- line: 17
        -- upvalues: v3 (copy), v5 (copy), Workspace (copy), LuckyBlockRotationUtil (copy)
        local LuckyBlockTheme = Workspace:GetAttribute("LuckyBlockTheme")

        if LuckyBlockTheme ~= nil then
            local v6 = LuckyBlockRotationUtil.getLuckyBlockIcon(LuckyBlockTheme)

            if v6 == nil then
                v6 = ""
            end

            v3(v6)
            v5(LuckyBlockRotationUtil.getNameOfTheme(LuckyBlockTheme))
        end

        local connection = Workspace:GetAttributeChangedSignal("LuckyBlockTheme"):Connect(function() -- line: 27
            -- upvalues: v3 (copy), v5 (copy), Workspace (copy), LuckyBlockRotationUtil (copy)
            local LuckyBlockTheme = Workspace:GetAttribute("LuckyBlockTheme")

            if LuckyBlockTheme == nil then
                return
            end

            local v7 = LuckyBlockRotationUtil.getLuckyBlockIcon(LuckyBlockTheme)

            if v7 == nil then
                v7 = ""
            end

            v3(v7)
            v5(LuckyBlockRotationUtil.getNameOfTheme(LuckyBlockTheme))
        end)

        return function() -- line: 38
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    return src.createElement(TopBarCard, {
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = v2,
            Size = UDim2.new(0, 20, 0, 20),
            ImageColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    TextSize = 14,
                    Text = v4,
                    Font = Enum.Font.SourceSansBold,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Limits = Vector2.new(300, 60)
                })
            })
        })
    })
end

local v8 = src2.new(src)(v1)

return {
    LuckyBlockThemeHud = src3.connect(function(_, p4) -- line: 65
        local t1 = {}

        for v9, v10 in p4 do
            t1[v9] = v10
        end

        return t1
    end)(v8)
}

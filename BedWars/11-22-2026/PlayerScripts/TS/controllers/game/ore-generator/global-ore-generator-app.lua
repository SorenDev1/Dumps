-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local GlobalOreGeneratorApp = src.Component:extend("GlobalOreGeneratorApp")

function GlobalOreGeneratorApp.init(p1, _) -- line: 15
    -- upvalues: src (copy)
    p1.notDisrupted = src.createBinding(false)
end

function GlobalOreGeneratorApp.getDisrupted(p3) -- line: 18
    return p3.props.Disrupted or p3.notDisrupted
end

function GlobalOreGeneratorApp.render(p4) -- line: 21
    -- upvalues: ColorUtil (copy), Empty (copy), KnitClient (copy), src (copy), getItemMeta (copy), ItemType (copy), ItemUtil (copy), Theme (copy)
    local v1 = getItemMeta(p4.props.ItemType)
    local v2 = ItemUtil.getDisplayName(p4.props.ItemType)
    local v3 = Color3.fromRGB(255, 255, 255)

    if p4.props.ItemType == ItemType.DIAMOND then
        v3 = ColorUtil.hexColor(5636095)
    elseif p4.props.ItemType == ItemType.EMERALD then
        v3 = ColorUtil.hexColor(5635925)
    elseif v1.displayNameColor then
        v3 = v1.displayNameColor
    end

    local CapturedByTeamId = p4.props.CapturedByTeamId
    local v4 = if CapturedByTeamId == "" or not CapturedByTeamId then nil else KnitClient.Controllers.TeamController:getTeamById(p4.props.CapturedByTeamId)
    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {}
    local v5 = #t2
    local t3 = {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.9),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = Theme.nametagBackgroundTransparency
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local v6 = #t4
    local v7 = p4:captureLabel(v2, v4, v3)

    if v7 then
        t4[v6 + 1] = v7
    end

    local v8 = #t4
    local v9 = p4:generatorLabel(v2, v3)

    if v9 then
        t4[v8 + 1] = v9
    end

    local v10 = #t4
    local v11 = p4:disruptedGeneratorLabel()

    if v11 then
        t4[v10 + 1] = v11
    end

    t2.GlobalOreGenerator = src.createElement("Frame", t3, t4)

    local v12 = p4:captureLockCountdownLabel(v4, UDim2.new(0, 0, 0.9, 6))

    if v12 then
        t2[v5 + 1] = v12
    end

    return src.createFragment({
        TeamOreGeneratorApp = src.createElement(Empty, t1, t2)
    })
end

function GlobalOreGeneratorApp.generatorLabel(p5, p6, p7) -- line: 78
    -- upvalues: src (copy)
    if p5.props.Capturable then
        return nil
    end

    local v13 = p5:getDisrupted():map(function(p8) -- line: 82
        return not p8
    end)

    return src.createFragment({
        Countdown = src.createFragment({
            Countdown = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                TextScaled = true,
                LayoutOrder = 1,
                Text = p5.props.Countdown:map(function(p9) -- line: 88
                    -- upvalues: p6 (copy)
                    return p6 .. " Generator [" .. tostring(p9) .. "]"
                end),
                Visible = v13,
                Size = UDim2.fromScale(1, 0.55),
                FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
                TextColor3 = p7
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.15, 0),
                    PaddingBottom = UDim.new(0.15, 0)
                })
            })
        }),
        GenTier = src.createFragment({
            GenTier = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                TextScaled = true,
                LayoutOrder = 2,
                Text = p5.props.Level:map(function(p10) -- line: 108
                    return "TIER " .. tostring(p10)
                end),
                Visible = v13,
                Size = UDim2.fromScale(1, 0.45),
                FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.08, 0),
                    PaddingBottom = UDim.new(0.15, 0)
                })
            })
        })
    })
end

function GlobalOreGeneratorApp.captureLabel(p11, p12, p13, p14) -- line: 128
    -- upvalues: ColorUtil (copy), src (copy)
    if not p11.props.Capturable then
        return nil
    end

    local v14 = p11:getDisrupted():map(function(p15) -- line: 132
        return not p15
    end)
    local v15 = src.joinBindings({
        level = p11.props.Level,
        countdown = p11.props.Countdown
    }):map(function(p16) -- line: 138
        -- upvalues: p12 (copy)
        local level, countdown = p16.level, p16.countdown

        return "<b>T" .. tostring(level) .. ":</b> " .. p12 .. " Generator <b>[" .. tostring(countdown) .. "]</b>"
    end)

    return src.createFragment({
        Countdown = src.createFragment({
            Countdown = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Font = "RobotoMono",
                RichText = true,
                TextScaled = true,
                LayoutOrder = 1,
                Text = v15,
                Visible = v14,
                Size = UDim2.fromScale(1, 0.55),
                TextColor3 = p14
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.15, 0),
                    PaddingBottom = UDim.new(0.15, 0)
                })
            })
        }),
        CapturedByTextLabel = src.createFragment({
            CapturedByTextLabel = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Font = "RobotoMono",
                RichText = true,
                TextScaled = true,
                LayoutOrder = 2,
                Text = if p13 then "<b>CAPTURED BY <font color=\"" .. ColorUtil.richTextColor(p13.color) .. "\">" .. string.upper(p13.name) .. "</font> TEAM</b>" else "<b>UNCAPTURED</b>",
                Visible = v14,
                Size = UDim2.fromScale(1, 0.45),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.08, 0),
                    PaddingBottom = UDim.new(0.15, 0)
                })
            })
        })
    })
end

function GlobalOreGeneratorApp.captureLockCountdownLabel(p17, p18, _) -- line: 184
    -- upvalues: src (copy)
    local CaptureLockCountdown = p17.props.CaptureLockCountdown

    if not CaptureLockCountdown then
        return nil
    end

    local v16 = src.joinBindings({
        seconds = CaptureLockCountdown,
        disrupted = p17:getDisrupted()
    }):map(function(p20) -- line: 192
        local seconds, disrupted = p20.seconds, p20.disrupted

        if seconds > 0 then
            return not disrupted
        end

        return false
    end)

    return src.createFragment({
        CaptureLockTextLabel = src.createElement("TextLabel", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            TextScaled = true,
            LayoutOrder = 2,
            Text = CaptureLockCountdown:map(function(p21) -- line: 199
                return "CAPTURE LOCK: " .. tostring(p21)
            end),
            Visible = v16,
            Size = UDim2.fromScale(1, 0.4),
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextTransparency = p18 and 0 or 0.3
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.08, 0)
            }),
            src.createElement("UIStroke")
        })
    })
end

function GlobalOreGeneratorApp.disruptedGeneratorLabel(p22) -- line: 220
    -- upvalues: src (copy)
    if p22.props.Disrupted then
        return src.createFragment({
            CapturedByTextLabel = src.createElement("TextLabel", {
                Text = "DISRUPTED",
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Font = "RobotoMono",
                TextScaled = true,
                LayoutOrder = 2,
                Visible = p22.props.Disrupted,
                Size = UDim2.fromScale(1, 0.75),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.08, 0),
                    PaddingBottom = UDim.new(0.15, 0)
                })
            })
        })
    end

    return nil
end

return {
    GlobalOreGeneratorApp = GlobalOreGeneratorApp
}

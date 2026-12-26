-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-chat-tag-color")
local ChatTagColorDefinition, ClanChatTagColorOptions = v1.ChatTagColorDefinition, v1.ClanChatTagColorOptions
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-types")
local CLAN_PODIUM_DISPLAY_NAME_ATTRIBUTE, CLAN_PODIUM_DISPLAY_TAG_ATTRIBUTE, CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE = v2.CLAN_PODIUM_DISPLAY_NAME_ATTRIBUTE, v2.CLAN_PODIUM_DISPLAY_TAG_ATTRIBUTE, v2.CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function getPodiumBillboardAdornee(p1) -- line: 14
    if p1:IsA("BasePart") then
        return p1
    end

    if not p1:IsA("Model") then
        return nil
    end

    local v3 = p1:FindFirstChild("NameplateAdornee", true)

    if if v3 == nil then v3 else v3:IsA("BasePart") then
        return v3
    end

    return p1.PrimaryPart or p1:FindFirstChildWhichIsA("BasePart", true)
end

local function readPodiumTagChatColorOption(p2) -- line: 31
    -- upvalues: ClanChatTagColorOptions (copy), CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE (copy)
    local Attribute = p2:GetAttribute(CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE)

    if type(Attribute) == "number" then
        return Attribute
    end

    return ClanChatTagColorOptions.Default
end

local function getNameplateOffset(p3, p4) -- line: 38
    return (if p3:IsA("Model") then p3:GetPivot() else p4.CFrame).RightVector * 4
end

local function v4(p5, p6) -- line: 42
    -- upvalues: src (copy), ChatTagColorDefinition (copy), ClanChatTagColorOptions (copy), CLAN_PODIUM_DISPLAY_NAME_ATTRIBUTE (copy), CLAN_PODIUM_DISPLAY_TAG_ATTRIBUTE (copy), CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE (copy), Theme (copy)
    local useState, useEffect = p6.useState, p6.useEffect

    local function v5() -- line: 45
        -- upvalues: p5 (copy), ClanChatTagColorOptions (copy), CLAN_PODIUM_DISPLAY_NAME_ATTRIBUTE (copy), CLAN_PODIUM_DISPLAY_TAG_ATTRIBUTE (copy), CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE (copy)
        local Attribute = p5.PodiumModel:GetAttribute(CLAN_PODIUM_DISPLAY_NAME_ATTRIBUTE)

        if Attribute == nil then
            Attribute = ""
        end

        local t1 = {
            name = Attribute
        }
        local Attribute2 = p5.PodiumModel:GetAttribute(CLAN_PODIUM_DISPLAY_TAG_ATTRIBUTE)

        t1.tag = if Attribute2 == nil then "" else Attribute2

        local Attribute3 = p5.PodiumModel:GetAttribute(CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE)

        t1.tagChatColorOption = if type(Attribute3) ~= "number" then ClanChatTagColorOptions.Default else Attribute3

        return t1
    end

    local v6, v7 = useState(v5)

    useEffect(function() -- line: 63
        -- upvalues: p5 (copy), v5 (copy), v7 (copy), CLAN_PODIUM_DISPLAY_NAME_ATTRIBUTE (copy), CLAN_PODIUM_DISPLAY_TAG_ATTRIBUTE (copy), CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE (copy)
        local function v8() -- line: 64
            -- upvalues: v5 (copy), v7 (copy)
            v7((v5()))
        end

        local connection = p5.PodiumModel:GetAttributeChangedSignal(CLAN_PODIUM_DISPLAY_NAME_ATTRIBUTE):Connect(v8)
        local connection2 = p5.PodiumModel:GetAttributeChangedSignal(CLAN_PODIUM_DISPLAY_TAG_ATTRIBUTE):Connect(v8)
        local connection3 = p5.PodiumModel:GetAttributeChangedSignal(CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE):Connect(v8)

        return function() -- line: 70
            -- upvalues: connection (copy), connection2 (copy), connection3 (copy)
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()
        end
    end, {})

    local v9 = ChatTagColorDefinition[v6.tagChatColorOption]
    local t2 = {
        AlwaysOnTop = true,
        LightInfluence = 0.5,
        MaxDistance = 80,
        ResetOnSpawn = false,
        Adornee = p5.Adornee,
        Size = UDim2.fromOffset(200, 68),
        StudsOffsetWorldSpace = p5.StudsOffsetWorldSpace
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t5 = {
        ClanName = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 22,
            TextScaled = true,
            TextWrapped = false,
            RichText = false,
            AutoLocalize = false,
            Size = UDim2.new(1, -8, 0, 28),
            Position = UDim2.fromOffset(4, 5),
            AutomaticSize = Enum.AutomaticSize.None,
            Text = v6.name,
            TextColor3 = Theme.textPrimary,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        }, {
            src.createElement("UITextSizeConstraint", {
                MinTextSize = 18,
                MaxTextSize = 26
            })
        })
    }
    local _ = #t5
    local v10 = v9.kind == "Gradient"

    if v10 then
        local t6 = {
            Color = v9.gradient
        }
        local rotation = v9.rotation

        t6.Rotation = if rotation == nil then 0 else rotation
        v10 = src.createElement("UIGradient", t6)
    end

    local t7 = {
        BackgroundTransparency = 1,
        TextSize = 17,
        TextScaled = true,
        TextWrapped = false,
        AutoLocalize = false,
        Size = UDim2.new(1, -8, 0, 22),
        Position = UDim2.fromOffset(4, 38),
        Text = "[" .. v6.tag .. "]",
        TextColor3 = if v9.kind == "Color" then v9.color else Color3.fromRGB(255, 255, 255),
        TextTransparency = v9.kind == "Gradient" and 0 or 0.25,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    }
    local t8 = {
        src.createElement("UITextSizeConstraint", {
            MinTextSize = 14,
            MaxTextSize = 20
        })
    }
    local v11 = #t8

    if v10 then
        t8[v11 + 1] = v10
    end

    t5.ClanTag = src.createElement("TextLabel", t7, t8)
    t3.NameplateRoot = src.createElement("Frame", t4, t5)

    return src.createFragment({
        ClanPodiumNameplateBillboard = src.createElement("BillboardGui", t2, t3)
    })
end

return {
    getPodiumBillboardAdornee = getPodiumBillboardAdornee,
    getNameplateOffset = getNameplateOffset,
    ClanPodiumNameplateBillboard = src2.new(src)(v4)
}

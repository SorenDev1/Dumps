-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, TooltipContainer = out.AutoSizedText, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local t1 = {
    Color3.fromRGB(86, 156, 214),
    Color3.fromRGB(206, 145, 120),
    Color3.fromRGB(78, 201, 176),
    Color3.fromRGB(197, 134, 192),
    Color3.fromRGB(220, 220, 170),
    Color3.fromRGB(215, 186, 125),
    Color3.fromRGB(156, 220, 254),
    Color3.fromRGB(244, 135, 113),
    Color3.fromRGB(181, 206, 168),
    Color3.fromRGB(209, 105, 105),
    Color3.fromRGB(147, 112, 219),
    Color3.fromRGB(64, 224, 208)
}

local function getScriptCollaborators(p1, p2, p3, p4) -- line: 12
    local t2 = {}

    for v1, v2 in p3 do
        if v1 ~= p4 and v2.scriptId == p1 then
            local v3 = p2[v1]

            if v3 then
                table.insert(t2, v3)
            end
        end
    end

    local function v4(p5, p6) -- line: 23
        return string.lower(p5.displayName) < string.lower(p6.displayName)
    end

    table.sort(t2, v4)

    return t2
end

local function getScriptCollaboratorIndicatorWidth(p7, p8) -- line: 29
    if p7 == 0 then
        return 0
    end

    local v7 = math.max(8, (math.round(10 * p8)))
    local v10 = math.max(2, (math.round(3 * p8)))
    local v11 = math.min(p7, 2)
    local v14 = v11 * v7 + math.max(0, v11 - 1) * v10

    if not (p7 > 2) then
        return v14
    end

    return v14 + v10 + math.max(16, (math.round(18 * p8)))
end

return {
    getScriptCollaborators = getScriptCollaborators,
    getScriptCollaboratorIndicatorWidth = getScriptCollaboratorIndicatorWidth,
    ScriptCollaboratorFileIndicator = function(p9) -- ScriptCollaboratorFileIndicator | line: 39
        -- upvalues: AutoSizedText (copy), TooltipContainer (copy), src (copy), t1 (copy), getScriptCollaboratorIndicatorWidth (copy)
        local v18 = #p9.collaborators
        local v19 = getScriptCollaboratorIndicatorWidth(v18, p9.fontSizeScale)
        local v22 = math.max(8, (math.round(10 * p9.fontSizeScale)))
        local v25 = math.max(2, (math.round(3 * p9.fontSizeScale)))
        local v28 = math.max(16, (math.round(18 * p9.fontSizeScale)))
        local zIndex = p9.zIndex

        if zIndex == nil then
            zIndex = 4
        end

        local t3 = {}
        local n1 = 0
        local v29 = false

        while true do
            if v29 then
                n1 += 1
            else
                v29 = true
            end

            if not (n1 < math.min(v18, 2)) then
                break
            end

            local v30 = p9.collaborators[n1 + 1]

            if v30 then
                table.insert(t3, v30)
            end
        end

        local function v31(p10, p11) -- line: 69
            -- upvalues: v22 (copy), v25 (copy), zIndex (ref), src (copy), t1 (copy)
            return src.createFragment({
                [p10.connectionId] = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Position = UDim2.fromOffset(p11 * (v22 + v25), 0),
                    Size = UDim2.fromOffset(v22, v22),
                    BackgroundColor3 = t1[p10.colorIndex % #t1 + 1] or t1[1],
                    ZIndex = zIndex + 1
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    }),
                    src.createElement("UIStroke", {
                        Thickness = 1,
                        Color = Color3.fromRGB(30, 30, 30)
                    })
                })
            })
        end

        local v32 = table.create(#t3)

        for v33, v34 in t3 do
            v32[v33] = v31(v34, v33 - 1, t3)
        end

        local t6 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = p9.anchorPoint or Vector2.new(1, 0.5),
            Position = p9.position,
            Size = UDim2.fromOffset(v19, v22),
            ZIndex = zIndex
        }
        local t7 = {}
        local v35 = #t7

        for v36, v37 in v32 do
            t7[v35 + v36] = v37
        end

        local v38 = #t7
        local v39 = v18 > 2 and src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset((v22 + v25) * 2, -1),
            Size = UDim2.fromOffset(v28, v22 + 2),
            Text = "+" .. tostring(v18 - 2),
            TextColor3 = Color3.fromRGB(190, 190, 190),
            TextSize = math.max(9, (math.round(10 * p9.fontSizeScale))),
            Font = Enum.Font.ArialBold,
            ZIndex = zIndex + 1
        })

        if v39 then
            t7[v38 + 1] = v39
        end

        local v43 = #t7
        local t9 = {
            PositionOffset = Vector2.new(0, 4)
        }
        local t10 = {}
        local v44 = #t10
        local t11 = {}
        local collaborators = p9.collaborators

        local function v45(p12) -- line: 130
            return p12.displayName
        end

        local v46 = table.create(#collaborators)

        for v47, v48 in collaborators do
            local _ = v47 - 1

            v46[v47] = v48.displayName
        end

        t11.Text = "Working here:\n" .. table.concat(v46, "\n")
        t11.Font = Enum.Font.SourceSansSemibold
        t11.TextSize = math.max(12, (math.round(14 * p9.fontSizeScale)))
        t11.Limits = Vector2.new(220, 240)
        t10[v44 + 1] = src.createElement(AutoSizedText, t11)
        t7[v43 + 1] = src.createElement(TooltipContainer, t9, t10)

        return src.createElement("Frame", t6, t7)
    end,
    SCRIPT_COLLABORATION_COLORS = t1
}

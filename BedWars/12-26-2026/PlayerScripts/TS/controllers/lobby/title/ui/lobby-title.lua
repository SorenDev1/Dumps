-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta")
local LobbyTitleDefaults, TitleMeta = v2.LobbyTitleDefaults, v2.TitleMeta

local function v3(p1, p2) -- line: 10
    -- upvalues: src (copy), TweenService (copy), v1 (copy), LobbyTitleDefaults (copy), TitleMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4 = useState(src.createRef())
    local v5 = TitleMeta[p1.TitleType]

    useEffect(function() -- line: 15
        -- upvalues: v4 (copy), v5 (copy), TweenService (copy), LobbyTitleDefaults (copy)
        local v6 = true
        local v7 = v4:getValue()

        if not v7 then
            return nil
        end

        local effects = v5.effects

        if effects ~= nil then
            effects = effects.rgb
        end

        local v8

        if effects then
            local n1 = 1
            local spawn = task.spawn
            local effects2 = effects

            spawn(function() -- line: 29
                -- upvalues: v6 (ref), v7 (copy), v8 (ref), n1 (ref), effects2 (copy), TweenService (copy)
                while v6 and v7.Parent ~= nil do
                    v8 = TweenService:Create(v7, TweenInfo.new(1), {
                        TextColor3 = effects2[n1 + 1]
                    })
                    v8:Play()
                    v8.Completed:Wait()
                    n1 += 1

                    local v9 = n1

                    if v9 >= #effects2 then
                        n1 = 0
                    end
                end
            end)
        else
            v7.TextColor3 = v5.color or LobbyTitleDefaults.color
        end

        return function() -- line: 46
            -- upvalues: v6 (ref), v8 (ref)
            v6 = false

            local v11 = v8

            if v11 ~= nil then
                v11:Cancel()
            end
        end
    end, { p1.TitleType })

    if not v5 then
        return src.createFragment()
    end

    local text = v5.text
    local suffix = p1.suffix

    if suffix ~= "" and suffix then
        text ..= p1.suffix
    end

    local v12 = v1.includes(text, "<font")
        or v1.includes(text, "<b>")
        or v1.includes(text, "<i>")
        or v1.includes(text, "<u>")
        or v1.includes(text, "<s>")
        or v1.includes(text, "<stroke")
    local t1 = {
        Text = text,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v5.backgroundColor or LobbyTitleDefaults.backgroundColor
    }
    local backgroundTransparency = v5.backgroundTransparency

    t1.BackgroundTransparency = if backgroundTransparency == nil then LobbyTitleDefaults.backgroundTransparency else backgroundTransparency
    t1.TextColor3 = v5.color or LobbyTitleDefaults.color
    t1.TextScaled = true
    t1.FontFace = Font.new(Font.fromEnum(v5.font or LobbyTitleDefaults.font).Family, v5.fontWeight or Enum.FontWeight.Regular)

    local stroke = v5.stroke

    t1.TextStrokeColor3 = if stroke ~= nil then stroke.color else stroke

    local stroke2 = v5.stroke

    if stroke2 ~= nil then
        stroke2 = stroke2.transparency
    end

    t1.TextStrokeTransparency = if stroke2 == nil then 1 else stroke2
    t1.RichText = v12
    t1.BorderSizePixel = 0
    t1.AutoLocalize = true
    t1[src.Ref] = v4

    local TextLabelProps = p1.TextLabelProps

    if TextLabelProps then
        for v13, v14 in TextLabelProps do
            t1[v13] = v14
        end
    end

    local t2 = {}
    local v15 = #t2
    local v16 = v5.stroke and src.createElement("UIStroke", {
        Color = v5.stroke.color,
        Thickness = v5.stroke.thickness,
        Transparency = v5.stroke.transparency
    })

    if v16 then
        t2[v15 + 1] = v16
    end

    return src.createFragment({
        LobbyTitle = src.createElement("TextLabel", t1, t2)
    })
end

return {
    LobbyTitle = src2.new(src)(v3)
}

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PvPArenaConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-config").PvPArenaConfig
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PvPArenaRoundIconContainer = RuntimeLib.import(script, script.Parent, "pvp-arena-round-icon-container").PvPArenaRoundIconContainer

local function v1(p1, p2) -- line: 10
    -- upvalues: Empty (copy), src (copy), PvPArenaConfig (copy), BedwarsImageId (copy), Theme (copy), PvPArenaRoundIconContainer (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {}
    local n1 = -2
    local v2 = false

    while true do
        if v2 then
            n1 += 1
        else
            v2 = true
        end

        if not (n1 <= 2) then
            break
        end

        local v3 = if n1 < 0 then 0.5 else 0
        local v4 = if n1 == 0 then Theme.mcYellow else Theme.textPrimary
        local v5 = if n1 == 0 then UDim2.fromScale(1, 1) else UDim2.fromScale(0.9, 0.9)
        local v6 = math.pow(n1, 3) * -0.1 / 6 + n1 * 1.9 / 6 + 0.5
        local v7 = math.clamp(n1, -1, 1)
        local v8 = p1.roundNumber + v7

        if PvPArenaConfig.isIntermissionStage(p1.stageNumber) and v7 < 0 then
            v8 += 1
        end

        local t2 = {
            Position = UDim2.fromScale(v6, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.1, 1)
        }
        local t3 = {}
        local v9 = #t3
        local v10 = n1 == 0 and src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ImageTransparency = 0.3,
            ZIndex = 2,
            Size = UDim2.fromScale(2, 2),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = BedwarsImageId.MISSION_TICKET_GLOW
        })

        if v10 then
            t3[v9 + 1] = v10
        end

        t3[#t3 + 1] = src.createElement(PvPArenaRoundIconContainer, {
            stageNumber = p1.stageNumber + n1,
            roundNumber = v8,
            ImageTransparency = v3,
            ImageColor3 = v4,
            FrameProps = {
                ZIndex = 3,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = v5
            }
        })
        table.insert(t1, (src.createElement(Empty, t2, t3)))
    end

    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.9, 0.22),
        Position = UDim2.fromScale(0.5, 0.79)
    }
    local t5 = {
        IconLine = src.createElement("Frame", {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 0.2),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.backgroundSecondary
        })
    }
    local _ = #t5
    local t6 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t7 = {}
    local v12 = #t7

    for v13, v14 in t1 do
        t7[v12 + v13] = v14
    end

    t5.EmptyIconArea = src.createElement("Frame", t6, t7)

    return src.createFragment({
        IconArea = src.createElement("Frame", t4, t5)
    })
end

return {
    PvPArenaRoundIconList = src2.new(src)(v1)
}

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent.Parent, "top-bar-theme").TopBarTheme
local HudTeamBox = RuntimeLib.import(script, script.Parent, "hud-team-box").HudTeamBox
local v1 = TopBarTheme.height / 2 - TopBarTheme.padding

local function getTeamBedWidth(p1, p2) -- line: 14
    -- upvalues: v1 (copy)
    local v2 = p2 ~= nil and p2
    local v3 = if v2 then math.ceil(p1 / 2) else p1

    return v3 * 18 + math.max(0, v3 - 1) * 8 + (if v2 then v1 else 0)
end

local function v7(p3, p4) -- line: 21
    -- upvalues: KnitClient (copy), src (copy), TopBarCard (copy), HudTeamBox (copy), v1 (copy)
    local useMemo, useEffect = p4.useMemo, p4.useEffect

    local function v8() -- line: 24
        -- upvalues: p3 (copy)
        local v9

        for v10, v11 in p3.Teams do
            local _ = v10 - 1
            local id = v11.id
            local MyTeam = p3.MyTeam

            if MyTeam ~= nil then
                MyTeam = MyTeam.id
            end

            if id == MyTeam == true then
                v9 = v11
                break
            end

            v9 = nil
        end

        if not v9 then
            return p3.Teams
        end

        local t1 = {
            v9
        }
        local v12 = #t1
        local Teams = p3.Teams
        local t2 = {}
        local n1 = 0

        for v13, v14 in Teams do
            local _ = v13 - 1

            if v14.id ~= v9.id == true then
                n1 += 1
                t2[n1] = v14
            end
        end

        table.move(t2, 1, #t2, v12 + 1, t1)

        return t1
    end

    local Teams, MyTeam = p3.Teams, p3.MyTeam

    if MyTeam ~= nil then
        MyTeam = MyTeam.id
    end

    local v15 = useMemo(v8, { Teams, MyTeam })
    local v16 = p3.TwoRows == true and #v15 > 4
    local v17 = if v16 then math.ceil(#v15 / 2) else #v15

    useEffect(function() -- line: 77
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.TopBarController:preloadBedsTopbarHud()
    end, {})

    local t3 = {
        LayoutOrder = p3.LayoutOrder,
        Inline = p3.Inline
    }
    local t4 = {}
    local v19 = #t4

    local function v20(p5, p6) -- line: 86
        -- upvalues: p3 (copy), src (copy), HudTeamBox (copy)
        local t5 = {
            Team = p5
        }
        local MyTeam = p3.MyTeam

        if MyTeam ~= nil then
            MyTeam = MyTeam.id
        end

        t5.IsLocalTeam = MyTeam == p5.id
        t5.LayoutOrder = p6

        return src.createFragment({
            [tostring(p6) .. "-" .. p5.id] = src.createElement(HudTeamBox, t5)
        })
    end

    local v21 = table.create(#v15)

    for v22, v23 in v15 do
        v21[v22] = v20(v23, v22 - 1, v15)
    end

    local t6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }
    local fromOffset = UDim2.fromOffset
    local v24 = #v15
    local v25 = v16 ~= nil and v16

    if v25 then
        v24 = math.ceil(v24 / 2)
    end

    t6.Size = fromOffset(v24 * 18 + math.max(0, v24 - 1) * 8 + (if v25 then v1 else 0), v16 and 40 or 28)

    local t7 = {
        src.createElement("UIGridLayout", {
            CellSize = UDim2.fromOffset(18, 18),
            CellPadding = UDim2.fromOffset(8, 4),
            FillDirection = Enum.FillDirection.Horizontal,
            FillDirectionMaxCells = math.max(1, v17),
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v29 = #t7

    for v30, v31 in v21 do
        t7[v29 + v30] = v31
    end

    t4[v19 + 1] = src.createElement("Frame", t6, t7)

    return src.createElement(TopBarCard, t3, t4)
end

local v32 = src2.new(src)(v7)

return {
    getTeamBedWidth = getTeamBedWidth,
    HudTeamBeds = src3.connect(function(p7, p8) -- line: 130
        local t8 = {}

        for v33, v34 in p8 do
            t8[v33] = v34
        end

        t8.MyTeam = p7.Game.myTeam

        return t8
    end)(v32)
}

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, ProgressBar = out.Empty, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace

local function v1(p1, p2) -- line: 11
    -- upvalues: Empty (copy), ProgressBar (copy), src (copy), RunService (copy), Workspace (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local StartTime = p1.StartTime

    if StartTime == nil then
        StartTime = Workspace:GetServerTimeNow()
    end

    local EndTime = p1.EndTime
    local v2 = EndTime - StartTime
    local v4, v5 = useState((math.clamp((v2 - (EndTime - Workspace:GetServerTimeNow())) / v2, 0, 1)))
    local v6, v7 = useState(false)

    useState("Spell Level 0")

    local v8 = useState({})

    useState({})
    useEffect(function() -- line: 28
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), RunService (copy), Workspace (copy)
        v7(false)

        local StartTime = p1.StartTime

        if StartTime == nil then
            StartTime = Workspace:GetServerTimeNow()
        end

        local EndTime = p1.EndTime
        local v9 = EndTime - StartTime
        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 38
            -- upvalues: EndTime (copy), v9 (copy), connection (ref), p1 (copy), v5 (copy), v7 (copy), Workspace (copy)
            local v10 = v9 - (EndTime - Workspace:GetServerTimeNow())

            v5((math.clamp(v10 / v9, 0, 1)))

            if not (v9 < v10) then
                return
            end

            if p1.HideOnComplete then
                v7(true)
                v5(0)
            end

            connection:Disconnect()
        end)

        return function() -- line: 50
            -- upvalues: connection (ref)
            connection:Disconnect()
        end
    end, {
        p1.EndTime,
        p1.StartTime
    })

    local t1 = {
        Size = p1.Size,
        Position = p1.Position,
        AnchorPoint = p1.AnchorPoint
    }
    local t2 = {}
    local v13 = #t2
    local t3 = {
        LayoutOrder = 1,
        Progress = v4,
        Hide = v6,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local ProgressBarConfig = p1.ProgressBarConfig

    if ProgressBarConfig then
        for v14, v15 in ProgressBarConfig do
            t3[v14] = v15
        end
    end

    local t4 = {}
    local v16 = #t4
    local v17 = p1[src.Children]

    if v17 then
        for v18, v19 in v17 do
            if type(v18) == "number" then
                t4[v16 + v18] = v19
            else
                t4[v18] = v19
            end
        end
    end

    t2[v13 + 1] = src.createElement(ProgressBar, t3, t4)

    local v20 = #v8 > 0

    if v20 then
        local t5 = {
            ZIndex = 10,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5)
        }
        local t6 = {}
        local v21 = #t6

        for v22, v23 in v8 do
            t6[v21 + v22] = v23
        end

        v20 = src.createFragment({
            PillDividersWrapper = src.createElement(Empty, t5, t6)
        })
    end

    if v20 then
        t2[v13 + 2] = v20
    end

    return src.createElement(Empty, t1, t2)
end

return {
    VoidHunterMarkDurationUI = src2.new(src)(v1)
}

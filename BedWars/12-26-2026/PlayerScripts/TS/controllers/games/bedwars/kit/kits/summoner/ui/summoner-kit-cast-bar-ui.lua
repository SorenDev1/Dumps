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

    local v8, v9 = useState({})
    local _, v10 = useState({})

    useEffect(function() -- line: 28
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), v9 (copy), v10 (copy), src (copy), RunService (copy), Workspace (copy)
        if p1.PlayerSpellLevel > 1 then
            local t1 = {}
            local t2 = {}
            local n1 = 0
            local v11 = false

            while true do
                if v11 then
                    n1 += 1
                else
                    v11 = true
                end

                if n1 < p1.PlayerSpellLevel then
                    table.insert(t2, (Color3.fromRGB(255, 255, 255)))
                    continue
                end

                break
            end

            local n2 = 0
            local v13 = false

            while true do
                if v13 then
                    n2 += 1
                else
                    v13 = true
                end

                if n2 < p1.PlayerSpellLevel - 1 then
                    table.insert(t1, (src.createFragment({
                        Divider = src.createElement("Frame", {
                            BackgroundTransparency = 0,
                            BorderSizePixel = 0,
                            ZIndex = 5,
                            Size = UDim2.fromScale(0.05, 1.2),
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = UDim2.fromScale((n2 + 1) / p1.PlayerSpellLevel, 0.5),
                            BackgroundColor3 = t2[n2 + 1]
                        })
                    })))
                    continue
                end

                break
            end

            v9(t1)
            v10(t2)
        end

        v7(false)

        local StartTime = p1.StartTime

        if StartTime == nil then
            StartTime = Workspace:GetServerTimeNow()
        end

        local EndTime = p1.EndTime
        local v15 = EndTime - StartTime
        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 87
            -- upvalues: EndTime (copy), v15 (copy), connection (ref), p1 (copy), v5 (copy), v7 (copy), v9 (copy), v10 (copy), src (copy), Workspace (copy)
            local v16 = v15 - (EndTime - Workspace:GetServerTimeNow())
            local v18 = math.clamp(v16 / v15, 0, 1)

            v5(v18)

            if p1.PlayerSpellLevel > 1 then
                local t3 = {}
                local t4 = {}
                local n3 = 0
                local v19 = false

                while true do
                    if v19 then
                        n3 += 1
                    else
                        v19 = true
                    end

                    if not (n3 < p1.PlayerSpellLevel) then
                        break
                    end

                    if n3 + 1 / p1.PlayerSpellLevel <= v18 then
                        table.insert(t4, (Color3.fromRGB(255, 201, 38)))
                    else
                        table.insert(t4, (Color3.fromRGB(204, 204, 204)))
                    end
                end

                local n4 = 0
                local v22 = false

                while true do
                    if v22 then
                        n4 += 1
                    else
                        v22 = true
                    end

                    if n4 < p1.PlayerSpellLevel - 1 then
                        table.insert(t3, (src.createFragment({
                            Divider = src.createElement("Frame", {
                                BackgroundTransparency = 0,
                                BorderSizePixel = 0,
                                ZIndex = 5,
                                Size = UDim2.fromScale(0.01, 1),
                                AnchorPoint = Vector2.new(0, 0.5),
                                Position = UDim2.fromScale((n4 + 1) / p1.PlayerSpellLevel, 0.5),
                                BackgroundColor3 = t4[n4 + 1]
                            })
                        })))
                        continue
                    end

                    break
                end

                v9(t3)
                v10(t4)
            end

            if not (v15 < v16) then
                return
            end

            if p1.HideOnComplete then
                v7(true)
                v5(0)
            end

            connection:Disconnect()
        end)

        return function() -- line: 162
            -- upvalues: connection (ref)
            connection:Disconnect()
        end
    end, {
        p1.EndTime,
        p1.StartTime
    })

    local t5 = {
        Size = p1.Size,
        Position = p1.Position,
        AnchorPoint = p1.AnchorPoint
    }
    local t6 = {}
    local v24 = #t6
    local t7 = {
        LayoutOrder = 1,
        Progress = v4,
        Hide = v6,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local ProgressBarConfig = p1.ProgressBarConfig

    if ProgressBarConfig then
        for v25, v26 in ProgressBarConfig do
            t7[v25] = v26
        end
    end

    local t8 = {}
    local v27 = #t8
    local v28 = p1[src.Children]

    if v28 then
        for v29, v30 in v28 do
            if type(v29) == "number" then
                t8[v27 + v29] = v30
            else
                t8[v29] = v30
            end
        end
    end

    t6[v24 + 1] = src.createElement(ProgressBar, t7, t8)

    local v31 = #v8 > 0

    if v31 then
        local t9 = {
            ZIndex = 10,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5)
        }
        local t10 = {}
        local v32 = #t10

        for v33, v34 in v8 do
            t10[v32 + v33] = v34
        end

        v31 = src.createFragment({
            PillDividersWrapper = src.createElement(Empty, t9, t10)
        })
    end

    if v31 then
        t6[v24 + 2] = v31
    end

    return src.createElement(Empty, t5, t6)
end

return {
    SummonerKitCastBarUI = src2.new(src)(v1)
}

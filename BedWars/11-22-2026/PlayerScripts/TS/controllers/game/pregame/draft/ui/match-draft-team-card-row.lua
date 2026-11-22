-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local MatchDraftTeamCard = RuntimeLib.import(script, script.Parent, "match-draft-team-card").MatchDraftTeamCard

local function v1(p1, p2) -- line: 9
    -- upvalues: Empty (copy), Maid (copy), src (copy), TweenService (copy), MatchDraftTeamCard (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    local function v3() -- line: 13
        -- upvalues: p1 (copy), v2 (copy), Maid (copy), TweenService (copy)
        local HighlightConfig = p1.HighlightConfig

        if HighlightConfig ~= nil then
            HighlightConfig = HighlightConfig.DisableAnimation
        end

        if HighlightConfig then
            return nil
        end

        local v4 = v2:getValue()

        if not v4 then
            return nil
        end

        local v5 = Maid.new()
        local v6 = TweenService:Create(v4, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0
        })
        local v7 = TweenService:Create(v4, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0.75
        })

        v5:GiveTask(v6.Completed:Connect(function() -- line: 32
            -- upvalues: v5 (copy), v7 (copy)
            v5:GiveTask(task.delay(0.5, function() -- line: 33
                -- upvalues: v7 (copy)
                v7:Play()
            end))
        end))
        v5:GiveTask(function() -- line: 37
            -- upvalues: v6 (copy)
            v6:Cancel()
            v6:Destroy()
        end)
        v5:GiveTask(v7.Completed:Connect(function() -- line: 41
            -- upvalues: v5 (copy), v6 (copy)
            v5:GiveTask(task.delay(0.5, function() -- line: 42
                -- upvalues: v6 (copy)
                v6:Play()
            end))
        end))
        v5:GiveTask(function() -- line: 46
            -- upvalues: v7 (copy)
            v7:Cancel()
            v7:Destroy()
        end)
        v6:Play()

        return function() -- line: 51
            -- upvalues: v4 (copy), v5 (copy)
            v5:Destroy()
            v4.Transparency = 0
        end
    end

    local HighlightConfig = p1.HighlightConfig

    if HighlightConfig ~= nil then
        HighlightConfig = HighlightConfig.DisableAnimation
    end

    local HighlightConfig2 = p1.HighlightConfig

    if HighlightConfig2 ~= nil then
        HighlightConfig2 = HighlightConfig2.Color
    end

    local HighlightConfig3 = p1.HighlightConfig

    if HighlightConfig3 ~= nil then
        HighlightConfig3 = HighlightConfig3.Hide
    end

    useEffect(v3, { HighlightConfig, HighlightConfig2, HighlightConfig3 })

    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 0.18),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {}
    local v8 = #t2
    local HighlightConfig4 = p1.HighlightConfig

    if HighlightConfig4 ~= nil then
        HighlightConfig4 = HighlightConfig4.Hide
    end

    local v9 = not HighlightConfig4

    if v9 then
        local t3 = {
            Size = UDim2.fromScale(1.75, 1),
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromScale(0, 0)
        }
        local HighlightConfig = p1.HighlightConfig

        if HighlightConfig ~= nil then
            HighlightConfig = HighlightConfig.Color
        end

        t3.BackgroundColor3 = if HighlightConfig == nil then Color3.fromRGB(255, 255, 255) else HighlightConfig
        t3[src.Ref] = v2
        v9 = src.createElement("Frame", t3, {
            src.createElement("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.5),
                    NumberSequenceKeypoint.new(0.5, 0.5),
                    NumberSequenceKeypoint.new(0.6, 1),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        })
    end

    local t4 = {
        Size = UDim2.fromScale(0.825, 1)
    }
    local t5 = {}
    local v10 = #t5

    if v9 then
        t5[v10 + 1] = v9
    end

    local v11 = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 1)
    }

    for v12, v13 in p1.CardData do
        t6[v12] = v13
    end

    t5[v11 + 1] = src.createElement(MatchDraftTeamCard, t6)
    t2[v8 + 1] = src.createElement(Empty, t4, t5)

    return src.createFragment({
        MatchDraftTeamCardRow = src.createElement(Empty, t1, t2)
    })
end

return {
    MatchDraftTeamCardRow = src2.new(src)(v1)
}

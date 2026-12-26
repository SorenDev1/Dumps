-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local MatchDraftBanBox = RuntimeLib.import(script, script.Parent, "match-draft-ban-box").MatchDraftBanBox
local MatchDraftPlayerCard = RuntimeLib.import(script, script.Parent, "match-draft-player-card").MatchDraftPlayerCard

local function v1(p1, p2) -- line: 10
    -- upvalues: Empty (copy), Maid (copy), src (copy), TweenService (copy), MatchDraftBanBox (copy), MatchDraftPlayerCard (copy)
    local useEffect = p2.useEffect
    local HighlightConfig = p1.HighlightConfig

    if HighlightConfig ~= nil then
        HighlightConfig = HighlightConfig.Mode
    end

    if HighlightConfig == nil then
        HighlightConfig = "LEFT"
    end

    local v2 = HighlightConfig == "LEFT"
    local v3 = if v2 then 1 else 0
    local v4 = src.createRef()

    local function v5() -- line: 23
        -- upvalues: p1 (copy), v4 (copy), Maid (copy), TweenService (copy)
        local HighlightConfig = p1.HighlightConfig

        if HighlightConfig ~= nil then
            HighlightConfig = HighlightConfig.DisableAnimation
        end

        if HighlightConfig then
            return nil
        end

        local v6 = v4:getValue()

        if not v6 then
            return nil
        end

        local v7 = Maid.new()
        local v8 = TweenService:Create(v6, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0
        })
        local v9 = TweenService:Create(v6, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0.75
        })

        v7:GiveTask(v8.Completed:Connect(function() -- line: 42
            -- upvalues: v7 (copy), v9 (copy)
            v7:GiveTask(task.delay(0.5, function() -- line: 43
                -- upvalues: v9 (copy)
                v9:Play()
            end))
        end))
        v7:GiveTask(function() -- line: 47
            -- upvalues: v8 (copy)
            v8:Cancel()
            v8:Destroy()
        end)
        v7:GiveTask(v9.Completed:Connect(function() -- line: 51
            -- upvalues: v7 (copy), v8 (copy)
            v7:GiveTask(task.delay(0.5, function() -- line: 52
                -- upvalues: v8 (copy)
                v8:Play()
            end))
        end))
        v7:GiveTask(function() -- line: 56
            -- upvalues: v9 (copy)
            v9:Cancel()
            v9:Destroy()
        end)
        v8:Play()

        return function() -- line: 61
            -- upvalues: v6 (copy), v7 (copy)
            v7:Destroy()
            v6.Transparency = 0
        end
    end

    local HighlightConfig2 = p1.HighlightConfig

    if HighlightConfig2 ~= nil then
        HighlightConfig2 = HighlightConfig2.DisableAnimation
    end

    local HighlightConfig3 = p1.HighlightConfig

    if HighlightConfig3 ~= nil then
        HighlightConfig3 = HighlightConfig3.Color
    end

    local HighlightConfig4 = p1.HighlightConfig

    if HighlightConfig4 ~= nil then
        HighlightConfig4 = HighlightConfig4.Hide
    end

    local HighlightConfig5 = p1.HighlightConfig

    if HighlightConfig5 ~= nil then
        HighlightConfig5 = HighlightConfig5.Mode
    end

    useEffect(v5, { HighlightConfig2, HighlightConfig3, HighlightConfig4, HighlightConfig5 })

    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 0.18),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {}
    local v10 = #t2
    local HighlightConfig6 = p1.HighlightConfig

    if HighlightConfig6 ~= nil then
        HighlightConfig6 = HighlightConfig6.Hide
    end

    local v11 = not HighlightConfig6

    if v11 then
        local t3 = {
            Size = UDim2.fromScale(2, 1),
            AnchorPoint = Vector2.new(v3, 0),
            Position = UDim2.fromScale(v3, 0)
        }
        local HighlightConfig = p1.HighlightConfig

        if HighlightConfig ~= nil then
            HighlightConfig = HighlightConfig.Color
        end

        t3.BackgroundColor3 = if HighlightConfig == nil then Color3.fromRGB(255, 255, 255) else HighlightConfig
        t3[src.Ref] = v4
        v11 = src.createElement("Frame", t3, {
            src.createElement("UIGradient", {
                Rotation = v2 and 180 or 0,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.5),
                    NumberSequenceKeypoint.new(0.5, 0.5),
                    NumberSequenceKeypoint.new(0.6, 1),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        })
    end

    local t5 = {
        Size = UDim2.fromScale(0.825, 1)
    }
    local t6 = {}
    local v12 = #t6

    if v11 then
        t6[v12 + 1] = v11
    end

    t6[#t6 + 1] = src.createElement(MatchDraftPlayerCard, {
        Size = UDim2.fromScale(1, 1),
        CardData = p1.CardData
    })
    t2[v10 + 1] = src.createElement(Empty, t5, t6)

    local v13 = not p1.HideBanBox and src.createElement(MatchDraftBanBox, {
        Size = UDim2.fromScale(0.175, 0.85),
        Position = UDim2.fromScale(0.87, 0.45),
        AnchorPoint = Vector2.new(0, 0.5),
        BanData = p1.BanData
    })

    if v13 then
        t2[v10 + 2] = v13
    end

    return src.createFragment({
        MatchDraftPlayerRow = src.createElement(Empty, t1, t2)
    })
end

return {
    MatchDraftPlayerRow = src2.new(src)(v1)
}

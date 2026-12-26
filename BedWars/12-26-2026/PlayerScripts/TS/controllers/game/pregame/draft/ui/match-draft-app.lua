-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local MapDataUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-data-util").MapDataUtil
local MatchDraftMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-mode").MatchDraftMode
local MatchDraftPhase = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-phase").MatchDraftPhase
local MatchDraftMultiTeamPage = RuntimeLib.import(script, script.Parent, "match-draft-multi-team-page").MatchDraftMultiTeamPage
local MatchDraftTwoTeamsPage = RuntimeLib.import(script, script.Parent, "match-draft-two-teams-page").MatchDraftTwoTeamsPage
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), Empty (copy), Maid (copy), src (copy), TweenService (copy), MapDataUtil (copy), MatchDraftMode (copy), MatchDraftPhase (copy), MatchDraftMultiTeamPage (copy), MatchDraftTwoTeamsPage (copy), images (copy)
    local useEffect, _, _, _ = p2.useEffect, p2.useState, p2.useValue, p2.useMemo
    local v2 = src.createRef()
    local MapId = p1.MapId
    local v3 = if MapId == "" or not MapId then MapDataUtil.DEFAULT_MAP_IMAGE else MapDataUtil.getMapImage(p1.MapId)

    if v3 == MapDataUtil.DEFAULT_MAP_IMAGE then
        v3 = images.ui.kit_selection.kit_draft_icon
    end

    local v4

    local function v5() -- line: 27
        -- upvalues: p1 (copy), v2 (copy), v4 (ref), Maid (copy), TweenService (copy)
        local v6 = v2:getValue()

        if not v6 then
            return nil
        end

        local v7 = Maid.new()
        local v8 = TweenService:Create(v6, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        })
        local v9 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        local v10 = TweenService:Create(v6, v9, {
            BackgroundColor3 = v4(sharedData)
        })

        v7:GiveTask(v8.Completed:Connect(function() -- line: 46
            -- upvalues: v7 (copy), v10 (copy)
            v7:GiveTask(task.delay(0.5, function() -- line: 47
                -- upvalues: v10 (copy)
                v10:Play()
            end))
        end))
        v7:GiveTask(function() -- line: 51
            -- upvalues: v8 (copy)
            v8:Cancel()
            v8:Destroy()
        end)
        v7:GiveTask(v10.Completed:Connect(function() -- line: 55
            -- upvalues: v7 (copy), v8 (copy)
            v7:GiveTask(task.delay(0.5, function() -- line: 56
                -- upvalues: v8 (copy)
                v8:Play()
            end))
        end))
        v7:GiveTask(function() -- line: 60
            -- upvalues: v10 (copy)
            v10:Cancel()
            v10:Destroy()
        end)
        v8:Play()

        return function() -- line: 65
            -- upvalues: v6 (copy), v7 (copy)
            v7:Destroy()
            v6.Transparency = 0
        end
    end

    local sharedData = p1.store.Draft.sharedData

    if sharedData ~= nil then
        sharedData = sharedData.matchDraftPhase
    end

    useEffect(v5, { sharedData })

    v4 = function(p3) -- line: 75
        -- upvalues: MatchDraftPhase (copy)
        if p3 == MatchDraftPhase.BANNING then
            return Color3.fromRGB(255, 153, 153)
        end

        if p3 == MatchDraftPhase.BANNING_TRANSITION or p3 == MatchDraftPhase.LOADING then
            return Color3.fromRGB(255, 255, 145)
        end

        if p3 == MatchDraftPhase.KIT_SELECT then
            return Color3.fromRGB(135, 135, 255)
        end

        return Color3.fromRGB(255, 255, 255)
    end

    local t2 = {
        DisplayOrder = 1500,
        IgnoreGuiInset = true
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        AutoButtonColor = false,
        ZIndex = -1,
        Size = UDim2.fromScale(1, 1),
        Image = v3,
        ScaleType = Enum.ScaleType.Crop
    }
    local t5 = {}
    local v11 = #t5
    local t6 = {
        ZIndex = -1,
        Size = UDim2.fromScale(1, 1)
    }
    local t7 = {
        HeaderPane = src.createElement("Frame", {
            Transparency = 0.2,
            BorderSizePixel = 0,
            ZIndex = -1,
            Size = UDim2.fromScale(1, 0.25),
            BackgroundColor3 = ColorUtil.BLACK
        }),
        LeftPane = src.createElement("Frame", {
            Transparency = 0.2,
            BorderSizePixel = 0,
            ZIndex = -1,
            Size = UDim2.fromScale(0.25, 0.75),
            Position = UDim2.fromScale(0, 0.25),
            BackgroundColor3 = ColorUtil.BLACK
        }),
        RightPane = src.createElement("Frame", {
            Transparency = 0.2,
            BorderSizePixel = 0,
            ZIndex = -1,
            Size = UDim2.fromScale(0.25, 0.75),
            Position = UDim2.fromScale(1, 0.25),
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = ColorUtil.BLACK
        })
    }
    local _ = #t7
    local t8 = {
        Transparency = 0.2,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.5, 0.75),
        Position = UDim2.fromScale(0.5, 0.25),
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local sharedData2 = p1.store.Draft.sharedData

    if sharedData2 ~= nil then
        sharedData2 = sharedData2.matchDraftPhase
    end

    t8.ZIndex = sharedData2 == MatchDraftPhase.LOADING and 1000 or -1
    t7.CenterBodyPane = src.createElement("Frame", t8)
    t5.DraftAppBackgroundTint = src.createElement(Empty, t6, t7)

    local t9 = {
        Size = UDim2.fromScale(1, 1)
    }
    local sharedData3 = p1.store.Draft.sharedData

    if sharedData3 ~= nil then
        sharedData3 = sharedData3.matchDraftPhase
    end

    t9.BackgroundColor3 = v4(sharedData3)
    t9[src.Ref] = v2
    t9.ZIndex = -1
    t5.BackgroundGradient = src.createElement("Frame", t9, {
        src.createElement("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.625, 1),
                NumberSequenceKeypoint.new(1, 0.3)
            }),
            Color = ColorSequence.new(ColorUtil.WHITE)
        })
    })

    local v12 = v11 + 1

    if p1.store.Draft.draftMode == MatchDraftMode.TWO_TEAMS then
        t5[v12] = src.createElement(MatchDraftTwoTeamsPage, {
            store = p1.store
        })
    elseif p1.store.Draft.draftMode == MatchDraftMode.MULTI_TEAM then
        t5[v12] = src.createElement(MatchDraftMultiTeamPage, {
            store = p1.store
        })
    else
        t5[v12] = src.createFragment()
    end

    t3.DraftAppBackground = src.createElement("ImageButton", t4, t5)

    return src.createElement("ScreenGui", t2, t3)
end

local v13 = src2.new(src)(v1)

return {
    MatchDraftApp = src3.connect(function(p4, p5) -- line: 180
        local t10 = {}

        for v14, v15 in p5 do
            t10[v14] = v15
        end

        t10.store = p4

        return t10
    end)(v13)
}

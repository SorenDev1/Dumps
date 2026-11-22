-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local EmoteShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "battle-pass", "ui", "RewardShowcase", "emote-showcase").EmoteShowcase
local RadialWheel = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "radial-wheel", "radial-wheel").RadialWheel
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local LockerPreviewUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-preview-util").LockerPreviewUtil
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local LockerPreviewButtons = RuntimeLib.import(script, script.Parent.Parent, "preview", "locker-preview-buttons").LockerPreviewButtons

local function v2(p1, p2) -- line: 14
    -- upvalues: Empty (copy), v1 (copy), src (copy), EmoteShowcase (copy), RadialWheel (copy), EmoteMeta (copy), EmoteType (copy), LockerPreviewUtil (copy), LockerTab (copy), LockerPreviewButtons (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v3, v4 = useState(0)
    local Element = p1.Element

    if Element ~= nil then
        Element = Element.itemEnum
    end

    local v5 = if Element == nil then nil else EmoteMeta[Element]
    local v6 = if p1.Element then LockerPreviewUtil.canPreviewLockerElement(p1.Element, LockerTab.EMOTES) else false
    local v7 = not v6 and Element ~= nil and Element ~= EmoteType.NONE and v5 ~= nil and (v5.image ~= nil or v5.animatedImage ~= nil or v5.spritesheet ~= nil)
    local v8 = v6 or v7
    local t1 = {}
    local SelectedEmotes = p1.SelectedEmotes

    local function v9(p3, p4) -- line: 29
        -- upvalues: p1 (copy), v4 (copy), t1 (copy), src (copy), EmoteShowcase (copy), EmoteMeta (copy)
        local v10 = EmoteMeta[p3]

        if not v10 then
            return nil
        end

        t1[p4] = {
            element = src.createElement(EmoteShowcase, {
                Emote = p3
            }),
            title = v10.name,
            onSelect = function() -- onSelect | line: 40
                -- upvalues: p4 (copy), p1 (copy), v4 (copy)
                v4(p4 - 1)
                p1.SetSelectedSlot(p4)
            end
        }
    end

    for v11, v12 in SelectedEmotes do
        v9(v12, v11, SelectedEmotes)
    end

    local v13 = false
    local n1 = 1

    while true do
        local v14 = n1

        if v13 then
            n1 += 1
            v14 = n1
        else
            v13 = true
        end

        if not (n1 <= 8) then
            break
        end

        if t1[n1] == nil then
            t1[n1] = {
                element = src.createElement(EmoteShowcase, {
                    Emote = EmoteType.NONE
                }),
                title = "Slot " .. tostring(n1),
                onSelect = function() -- onSelect | line: 71
                    -- upvalues: p1 (copy), v4 (copy), v14 (ref)
                    v4(v14 - 1)
                    p1.SetSelectedSlot(v14)
                end
            }
        end

        n1 = v14
    end

    local function v15() -- line: 81
        -- upvalues: p1 (copy), v3 (copy), v8 (copy), t1 (copy), Empty (copy), v1 (copy), src (copy), RadialWheel (copy)
        local createElement = src.createElement
        local t4 = {}

        t4.Size = if v8 then UDim2.fromScale(1, 0.5) else UDim2.fromScale(1, 1)

        local AnchorPoint = p1.AnchorPoint

        if not AnchorPoint then
            AnchorPoint = if v8 then Vector2.new(0.5, 0) else Vector2.new(0.5, 0.5)
        end

        t4.AnchorPoint = AnchorPoint

        local Position = p1.Position

        if not Position then
            Position = if v8 then UDim2.fromScale(0.5, 0) else UDim2.fromScale(0.5, 0.5)
        end

        t4.Position = Position

        return createElement(Empty, t4, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement(RadialWheel, {
                numSlices = 8,
                angleOffset = 270,
                limitHoverDistance = true,
                enableClickToSelect = true,
                entries = v1.values(t1),
                highlightSlice = v3,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.9, 0.9)
            })
        })
    end

    local t5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }
    local t6 = { src.createElement(v15) }
    local v16 = #t6

    if v7 then
        v7 = Element ~= nil and src.createFragment({
            StaticEmotePreview = src.createElement(Empty, {
                Size = UDim2.new(1, 0, 0.48, 0),
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0.5)
            }, {
                src.createElement(EmoteShowcase, {
                    Emote = Element,
                    Size = UDim2.fromScale(0.8, 0.8)
                })
            })
        })
    end

    if v7 then
        t6[v16 + 1] = v7
    end

    local v17 = #t6
    local v18 = v6 and src.createElement(LockerPreviewButtons, {
        CanReplay = true,
        Tab = LockerTab.EMOTES,
        Element = p1.Element
    })

    if v18 then
        t6[v17 + 1] = v18
    end

    return src.createFragment({
        LockerShowcase = src.createElement("Frame", t5, t6)
    })
end

return {
    LockerEmoteRadialWheel = src2.new(src)(v2)
}

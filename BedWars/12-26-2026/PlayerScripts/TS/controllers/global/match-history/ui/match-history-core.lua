-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Empty, IconButton = out.AutoCanvasScrollingFrame, out.Empty, out.IconButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchHistoryEntryCard = RuntimeLib.import(script, script.Parent, "match-history-entry-card").MatchHistoryEntryCard
local MatchHistoryEntryInfo = RuntimeLib.import(script, script.Parent, "match-history-entry-info").MatchHistoryEntryInfo

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoCanvasScrollingFrame (copy), Empty (copy), IconButton (copy), src (copy), BedwarsImageId (copy), MatchHistoryEntryCard (copy), MatchHistoryEntryInfo (copy)
    local v2, v3 = p2.useState(nil)
    local v4

    if v2 ~= nil then
        v4 = src.createFragment({
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            }),
            HeaderActions = src.createFragment({
                HeaderActions = src.createElement(Empty, {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.05)
                }, {
                    BackButton = src.createElement(IconButton, {
                        Size = UDim2.fromScale(1, 1),
                        SizeConstraint = "RelativeYY",
                        Position = UDim2.fromScale(1, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = BedwarsImageId.ARROW_LEFT,
                        [src.Event.Activated] = function() -- line: 71
                            -- upvalues: v3 (copy)
                            v3(nil)
                        end
                    })
                })
            }),
            src.createElement(MatchHistoryEntryCard, {
                LayoutOrder = 2,
                userId = p1.userId,
                match = v2,
                onClick = function() -- onClick | line: 80
                    -- upvalues: v3 (copy)
                    v3(nil)
                end
            }),
            src.createElement(MatchHistoryEntryInfo, {
                userId = p1.userId,
                match = v2
            })
        })
    else
        local matchHistory = p1.matchHistory

        local function v5(p3, p4) -- line: 18
            return p3.matchStartTime > p4.matchStartTime
        end

        table.sort(matchHistory, v5)

        local function v6(p5) -- line: 22
            -- upvalues: p1 (copy), v3 (copy), src (copy), MatchHistoryEntryCard (copy)
            return src.createElement(MatchHistoryEntryCard, {
                userId = p1.userId,
                match = p5,
                onClick = function() -- onClick | line: 26
                    -- upvalues: p5 (copy), v3 (copy)
                    v3(p5)
                end
            })
        end

        local v8 = table.create(#matchHistory)

        for v9, v10 in matchHistory do
            v8[v9] = v6(v10, v9 - 1, matchHistory)
        end

        local t2 = {
            ScrollingFrameProps = {
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0.92, 0)
            }
        }
        local t3 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0, 10)
            })
        }
        local v11 = #t3

        for v12, v13 in v8 do
            t3[v11 + v12] = v13
        end

        v4 = src.createElement(AutoCanvasScrollingFrame, t2, t3)
    end

    local t11 = {
        Size = p1.Size or UDim2.fromScale(1, 1),
        LayoutOrder = p1.LayoutOrder
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }

    t12[#t12 + 1] = v4

    return src.createElement(Empty, t11, t12)
end

return {
    MatchHistoryCore = src2.new(src)(v1)
}

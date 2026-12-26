-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding, TextInputComponent = out.ColorUtil, out.Empty, out.Padding, out.TextInputComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PaginationPageButton = RuntimeLib.import(script, script.Parent, "pagination-page-button").PaginationPageButton

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), TextInputComponent (copy), src (copy), PaginationPageButton (copy)
    local _ = p2.useState
    local NumPagesAroundCurr = p1.NumPagesAroundCurr

    if NumPagesAroundCurr == nil then
        NumPagesAroundCurr = 2
    end

    local function v2(p3) -- line: 19
        -- upvalues: p1 (copy)
        p1.OnPageChage(p3)
    end

    local t1 = {}
    local n1 = 1
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if n1 <= math.min(p1.Page - 1, NumPagesAroundCurr) then
            table.insert(t1, (src.createElement(PaginationPageButton, {
                Page = p1.Page - n1,
                CurrentPage = p1.Page,
                SetPage = v2
            })))
            continue
        end

        break
    end

    local t2 = {}
    local n2 = 1
    local v6 = false

    while true do
        if v6 then
            n2 += 1
        else
            v6 = true
        end

        local _math = math
        local TotalPages = p1.TotalPages
        local v7 = if TotalPages ~= 0 and TotalPages == TotalPages and TotalPages then p1.TotalPages - p1.Page else NumPagesAroundCurr

        if n2 <= _math.min(v7, NumPagesAroundCurr) then
            table.insert(t2, (src.createElement(PaginationPageButton, {
                Page = p1.Page + n2,
                CurrentPage = p1.Page,
                SetPage = v2
            })))
            continue
        end

        break
    end

    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v9, v10 in FrameProps do
            t3[v9] = v10
        end
    end

    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        })
    }
    local v11 = #t4
    local v12 = NumPagesAroundCurr < p1.Page - 1 and src.createFragment({
        PREV = src.createFragment({
            PREV = src.createElement("TextButton", {
                Text = "PREV",
                Size = UDim2.new(0.1, 0, 1, 0),
                TextColor3 = ColorUtil.WHITE,
                TextScaled = true,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                BackgroundColor3 = Color3.fromRGB(21, 21, 38),
                BorderSizePixel = 0,
                [src.Event.Activated] = function() -- line: 98
                    -- upvalues: p1 (copy)
                    if p1.Page == 1 then
                        return nil
                    end

                    local v13 = p1.Page - 1

                    p1.OnPageChage(v13)
                end,
                LayoutOrder = 1
            }, {
                src.createElement(Padding, {
                    Padding = {
                        Horizontal = 6,
                        Vertical = 6
                    }
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.2, 0)
                })
            })
        }),
        src.createElement(PaginationPageButton, {
            Page = 1,
            CurrentPage = p1.Page,
            SetPage = v2
        }),
        src.createElement(TextInputComponent, {
            ClearTextOnEnter = true,
            OnFocusLost = function(p4) -- OnFocusLost | line: 123
                -- upvalues: p1 (copy)
                local v16 = tonumber(p4)

                if v16 ~= 0 and v16 == v16 and v16 then
                    local TotalPages = p1.TotalPages
                    local v17 = v16

                    if TotalPages == 0 then
                    elseif TotalPages == TotalPages and TotalPages then
                        v17 = math.clamp(v16, 1, p1.TotalPages)
                    end

                    p1.OnPageChage(v17)
                end
            end,
            TextBox = {
                PlaceholderText = "...",
                ClearTextOnFocus = true,
                LayoutOrder = 2,
                Size = UDim2.new(0.125, 0, 1, 0)
            },
            MaxCharacters = #tostring(p1.TotalPages)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1.75
            })
        })
    })

    if v12 then
        t4[v11 + 1] = v12
    end

    local v18 = #t4

    for v19, v20 in t1 do
        t4[v18 + v19] = v20
    end

    local v21 = #t4

    t4[v21 + 1] = src.createElement(PaginationPageButton, {
        Page = p1.Page,
        CurrentPage = p1.Page,
        SetPage = v2
    })

    for v22, v23 in t2 do
        t4[v21 + 1 + v22] = v23
    end

    local v24 = #t4
    local v25 = p1.TotalPages ~= nil and NumPagesAroundCurr <= p1.TotalPages - p1.Page and src.createFragment({
        src.createElement(TextInputComponent, {
            ClearTextOnEnter = true,
            OnFocusLost = function(p5) -- OnFocusLost | line: 163
                -- upvalues: p1 (copy)
                local v26 = tonumber(p5)

                if v26 ~= 0 and v26 == v26 and v26 then
                    local v27 = math.clamp(v26, 1, p1.TotalPages)

                    p1.OnPageChage(v27)
                end
            end,
            TextBox = {
                PlaceholderText = "...",
                ClearTextOnFocus = true,
                Size = UDim2.new(0.125, 0, 1, 0),
                LayoutOrder = p1.Page + 3
            },
            MaxCharacters = #tostring(p1.TotalPages)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1.75
            })
        }),
        src.createElement(PaginationPageButton, {
            Page = p1.TotalPages,
            CurrentPage = p1.Page,
            SetPage = v2
        })
    })

    if v25 then
        t4[v24 + 1] = v25
    end

    local _ = #t4
    local t9 = {
        Text = "NEXT",
        Size = UDim2.new(0.1, 0, 1, 0),
        TextColor3 = ColorUtil.WHITE,
        TextScaled = true,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        BackgroundColor3 = Color3.fromRGB(21, 21, 38),
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 200
            -- upvalues: p1 (copy)
            if p1.Page == p1.TotalPages then
                return nil
            end

            local v28 = p1.Page + 1

            p1.OnPageChage(v28)
        end
    }
    local TotalPages = p1.TotalPages

    t9.LayoutOrder = if TotalPages == nil then p1.Page + 1 else TotalPages
    t4.NEXT = src.createElement("TextButton", t9, {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 6,
                Vertical = 6
            }
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.2, 0)
        })
    })

    return src.createFragment({
        Pagination = src.createElement(Empty, t3, t4)
    })
end

return {
    Pagination = src2.new(src)(v1)
}

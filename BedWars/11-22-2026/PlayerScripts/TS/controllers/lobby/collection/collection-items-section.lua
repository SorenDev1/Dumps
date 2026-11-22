-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CollectionItemFrame = RuntimeLib.import(script, script.Parent, "collection-item-frame").CollectionItemFrame
local CollectionSectionMeta = RuntimeLib.import(script, script.Parent, "collection-sections").CollectionSectionMeta

local function v1(p1, p2) -- line: 10
    -- upvalues: Empty (copy), src (copy), CollectionItemFrame (copy), CollectionSectionMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.Section)
    local v4, v5 = useState(nil)

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v5 (copy), CollectionSectionMeta (copy)
        v3(p1.Section)
        v5(CollectionSectionMeta[v2])
    end, { p1.Section })

    local t1 = {
        BackgroundTransparency = 1,
        Size = p1.Size or UDim2.fromScale(1, 1)
    }
    local t2 = {}
    local v6 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 0.16)
    }
    local title

    if v4 ~= nil then
        title = v4.title

        if title ~= nil then
            title = string.upper(title)
        end
    else
        title = v4
    end

    t3.Text = title
    t3.TextScaled = true
    t3.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t3.TextColor3 = Color3.fromRGB(255, 255, 255)
    t3.TextXAlignment = "Left"
    t3.BackgroundTransparency = 1
    t2.Title = src.createElement("TextLabel", t3)

    local skinBaseItemTypes

    if v4 ~= nil then
        skinBaseItemTypes = v4.skinBaseItemTypes

        if skinBaseItemTypes ~= nil then
            local function v7(p3) -- line: 46
                -- upvalues: p1 (copy), src (copy), CollectionItemFrame (copy)
                return src.createElement(CollectionItemFrame, {
                    AppId = "CollectionItemFrame",
                    BaseItemSkinType = p3,
                    Loading = p1.Loading,
                    OnClick = function() -- OnClick | line: 52
                        -- upvalues: p3 (copy), p1 (copy)
                        local SetSelectedBaseItemSkin = p1.SetSelectedBaseItemSkin

                        if SetSelectedBaseItemSkin ~= nil then
                            SetSelectedBaseItemSkin(p3)
                        end
                    end,
                    GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            end

            local v8 = table.create(#skinBaseItemTypes)

            for v9, v10 in skinBaseItemTypes do
                v8[v9] = v7(v10, v9 - 1, skinBaseItemTypes)
            end

            skinBaseItemTypes = v8
        end
    else
        skinBaseItemTypes = v4
    end

    local t5 = {
        Size = UDim2.fromScale(1, 0.74),
        Position = UDim2.fromScale(0, 0.26)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0.01, 0)
        })
    }
    local v11 = #t6

    if skinBaseItemTypes then
        for v12, v13 in skinBaseItemTypes do
            t6[v11 + v12] = v13
        end
    end

    local v14 = #t6
    local v15 = if v4 == nil then v4 else v4.lockerCategory

    v15 = v15 and src.createElement(CollectionItemFrame, {
        AppId = "CollectionItemFrame",
        LockerCategory = v4.lockerCategory,
        Loading = p1.Loading,
        Size = UDim2.fromScale(1, 1),
        OnClick = function() -- OnClick | line: 103
            -- upvalues: p1 (copy)
            local OnLockerClick = p1.OnLockerClick

            if OnLockerClick ~= nil then
                OnLockerClick()
            end
        end,
        GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 2.14
        })
    })

    if v15 then
        t6[v14 + 1] = v15
    end

    t2.ItemList = src.createElement(Empty, t5, t6)

    local v16 = p1[src.Children]

    if v16 then
        for v17, v18 in v16 do
            if type(v17) == "number" then
                t2[v6 + v17] = v18
            else
                t2[v17] = v18
            end
        end
    end

    return src.createFragment({
        Section = src.createElement("Frame", t1, t2)
    })
end

return {
    CollectionItemsSection = src2.new(src)(v1)
}

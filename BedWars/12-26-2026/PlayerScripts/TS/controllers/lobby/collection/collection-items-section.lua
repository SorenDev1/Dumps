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

            local v9 = table.create(#skinBaseItemTypes)

            for v10, v11 in skinBaseItemTypes do
                v9[v10] = v7(v11, v10 - 1, skinBaseItemTypes)
            end

            skinBaseItemTypes = v9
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
    local v12 = #t6

    if skinBaseItemTypes then
        for v13, v14 in skinBaseItemTypes do
            t6[v12 + v13] = v14
        end
    end

    local v15 = #t6
    local v16 = if v4 == nil then v4 else v4.lockerCategory

    v16 = v16 and src.createElement(CollectionItemFrame, {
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

    if v16 then
        t6[v15 + 1] = v16
    end

    t2.ItemList = src.createElement(Empty, t5, t6)

    local v17 = p1[src.Children]

    if v17 then
        for v18, v19 in v17 do
            if type(v18) == "number" then
                t2[v6 + v18] = v19
            else
                t2[v18] = v19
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

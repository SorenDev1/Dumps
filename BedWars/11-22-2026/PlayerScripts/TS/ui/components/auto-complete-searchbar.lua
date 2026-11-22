-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, ImageId, StringUtil = out.ColorUtil, out.DeviceUtil, out.ImageId, out.StringUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ROBLOX_AVATAR = 0
t1[0] = "ROBLOX_AVATAR"
self.MANUAL = 1
t1[1] = "MANUAL"

local function v4(p1, p2) -- line: 25
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), ImageId (copy), StringUtil (copy), v1 (copy), src (copy), v2 (copy), OfflinePlayerUtil (copy), Theme (copy), self (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v5, v6 = useState("")
    local v7, v8 = useState("")
    local v9, v10 = useState("")
    local v11, v12 = useState(false)
    local t4 = {}

    for v13, v14 in p1 do
        t4[v13] = v14
    end

    local MaxCharLength = t4.MaxCharLength
    local v15 = MaxCharLength

    if MaxCharLength == nil then
        v15 = 20
    end

    local v16 = useValue(src.createRef())
    local v17 = useValue({})
    local v18 = useValue({})
    local v19 = useValue({})

    useEffect(function() -- line: 47
        -- upvalues: p1 (copy), v17 (copy), v18 (copy), v19 (copy)
        table.clear(v19.value)
        table.clear(v18.value)
        table.clear(v17.value)

        for _, v20 in p1.Items do
            v19.value[v20.key] = v20
            v18.value[v20.key] = v20.key
            table.insert(v17.value, v20.key)

            if v20.aliases then
                for _, v21 in v20.aliases do
                    v18.value[v21] = v20.key
                    table.insert(v17.value, v21)
                end
            end
        end

        table.sort(v17.value)
    end, { p1.Items })
    useEffect(function() -- line: 74
        -- upvalues: p1 (copy), v16 (copy)
        if not p1.AutoFocus then
            return nil
        end

        task.delay(0, function() -- line: 78
            -- upvalues: v16 (copy)
            local v22 = v16.value:getValue()

            if v22 ~= nil then
                v22:CaptureFocus()
            end
        end)
    end, {})

    local function v23(p3) -- line: 86
        -- upvalues: v17 (copy), v18 (copy)
        local v24

        for v25, v26 in v17.value do
            local _ = v25 - 1

            if string.sub(string.lower(v26), 1, #p3) == string.lower(p3) == true then
                v24 = v26
                break
            end

            v24 = nil
        end

        local t5, v29, v30

        if v24 == "" then
            v30 = true
        elseif v24 then
            t5 = {}
            v29 = v18.value[v24]

            if v29 == nil then
                v29 = v24
            end

            v30 = false
        else
            v30 = true
        end

        if v30 then
            return nil
        end

        t5.itemKey = v29
        t5.usedAlias = v24

        return t5
    end

    local v31

    local function v32(p4, p5) -- line: 125
        -- upvalues: p1 (copy), v5 (copy), v6 (copy), v8 (copy), v10 (copy), v19 (copy), v23 (copy), v31 (ref), OfflinePlayerUtil (copy), self (copy)
        local v34 = p4.Text .. string.sub(p5, #p4.Text + 1)

        v31(p5, p4)
        v6(p5)
        v8(v34)

        if p1.ShowImage == self.MANUAL then
            local v35 = v23(p5)

            if v35 then
                local itemKey = v35.itemKey
                local v36 = v19.value[itemKey]
                local v37 = if v36 == nil then v36 else v36.image

                if v37 ~= "" and v37 then
                    v10(v36.image)
                end
            end
        elseif p1.ShowImage == self.ROBLOX_AVATAR and v5 ~= p5 then
            OfflinePlayerUtil.loadUserAvatarFromName(p5):andThen(function(p6) -- line: 149
                -- upvalues: v10 (copy)
                v10(p6)
            end)
        end
    end

    local function v38(p7) -- line: 161
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), v10 (copy), v15 (ref), v17 (copy), v18 (copy), v23 (copy), v32 (copy), StringUtil (copy)
        if #p7.Text > v15 then
            p7.Text = string.sub(p7.Text, 1, v15)

            return nil
        end

        if #p7.Text > 0 then
            local v40 = v23(p7.Text)

            if v40 then
                v32(p7, v40.usedAlias)
            else
                v6("")
                v10("")
                v8("")
            end

            StringUtil.fuzzySearch(p7.Text, v17.value):andThen(function(p8) -- line: 175
                -- upvalues: p7 (copy), p1 (copy), v18 (copy)
                if not p8 then
                    return
                end

                local t6 = {}
                local n1 = 0
                local v41 = false

                while true do
                    if v41 then
                        n1 += 1
                    else
                        v41 = true
                    end

                    if not (n1 < #p8) then
                        break
                    end

                    local v42 = p8[n1 + 1]
                    local v43 = v18.value[v42]
                    local v44 = if v43 == "" then v43 else v43 and t6[v43] ~= nil
                    local v45, v46

                    if v44 == "" then
                        v45 = if v43 == "" then v43 else v43 and v43 ~= v42
                        v46 = false
                    elseif v44 then
                        v46 = true
                    else
                        v45 = if v43 == "" then v43 else v43 and v43 ~= v42
                        v46 = false
                    end

                    if v46 then
                        table.remove(p8, n1 + 1)
                        n1 -= 1
                    else
                        if v45 ~= "" and v45 then
                            p8[n1 + 1] = v43
                        end

                        t6[if v43 == nil then v42 else v43] = true
                    end
                end

                p1.OnTextChange(p7.Text, p8)
            end)
        else
            v6("")
            v10("")
            v8("")

            local Text = p7.Text
            local Items = p1.Items

            local function v47(p9) -- line: 230
                return p9.key
            end

            local v48 = table.create(#Items)

            for v49, v50 in Items do
                local _ = v49 - 1

                v48[v49] = v50.key
            end

            p1.OnTextChange(Text, v48)
        end
    end

    v31 = function(p10, p11) -- line: 243
        -- upvalues: v12 (copy)
        if string.lower(p11.Text) == string.lower(p10) then
            v12(true)
        else
            v12(false)
        end
    end

    local function v51(p12, p13, _) -- line: 250
        -- upvalues: p1 (copy), v5 (copy), v6 (copy), v10 (copy), v12 (copy), v16 (copy), v19 (copy), OfflinePlayerUtil (copy), self (copy)
        if not v16.value:getValue() then
            return nil
        end

        if not p13 or v5 == "" then
            if p12.Text ~= "" and p1.ShowImage == self.ROBLOX_AVATAR then
                OfflinePlayerUtil.loadUserAvatarFromName(p12.Text):andThen(function(p15) -- line: 262
                    -- upvalues: v10 (copy)
                    v10(p15)
                end)
            end
        else
            v16.value:getValue().Text = v5
            v6(v5)
        end

        task.spawn(function() -- line: 268
            -- upvalues: p12 (copy), p13 (copy), p1 (copy), v5 (copy), v16 (copy), v19 (copy)
            local v52 = if v5 == "" then nil else v19.value[v5]
            local OnFocusLost = p1.OnFocusLost

            if OnFocusLost == nil then
                return
            end

            OnFocusLost(p13, p12, {
                item = v52,
                exactMatch = string.lower(v16.value:getValue().Text) == string.lower(v5)
            })
        end)
        v12(true)
    end

    useEffect(function() -- line: 283
        -- upvalues: p1 (copy), v6 (copy), v12 (copy), v16 (copy)
        local Text = v16.value:getValue().Text

        if p1.InputText == nil or Text == p1.InputText then
            return
        end

        v16.value:getValue().Text = p1.InputText
        v6(p1.InputText)
        v12(true)
    end, { p1.InputText })
    useEffect(function() -- line: 291
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), v10 (copy), v16 (copy), v32 (copy), v2 (copy)
        local PredictionTarget = p1.PredictionTarget

        if PredictionTarget == "" or not PredictionTarget then
            return nil
        end

        local v53 = v16.value:getValue()

        if not v53 then
            return nil
        end

        if #v53.Text == 0 then
            v6("")
            v10("")
            v8("")

            return nil
        end

        if v2.startsWith(p1.PredictionTarget, v53.Text) then
            v32(v53, p1.PredictionTarget)
        else
            v10("")
            v8("")
        end
    end, { p1.PredictionTarget })
    src.createRef()

    local t8 = {}

    for v54, v55 in p1 do
        t8[v54] = v55
    end

    t8.MaxCharLength = nil
    t8.Items = nil
    t8.InputText = nil
    t8.OnTextChange = nil
    t8.ShowImage = nil
    t8.PlaceHolderText = nil
    t8.HideSearchIcon = nil
    t8.PredictionTarget = nil
    t8.OnFocusLost = nil
    t8.OnFocused = nil
    t8.AutoFocus = nil
    t8.PlaceHolderColor3 = nil
    t8.TextColor3 = nil
    t8.CustomSearchIcon = nil
    t8.BarColor = nil
    t8.BarTransparency = nil
    t8.CornerRadius = nil
    t8[src.Children] = nil

    local v56 = if p1[src.Children] then v1.values(p1[src.Children]) else nil
    local t9 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, -26),
        BackgroundColor3 = p1.BarColor or Theme.backgroundTertiary
    }
    local BarTransparency = p1.BarTransparency

    t9.Transparency = if BarTransparency == nil then 0 else BarTransparency
    t9.LayoutOrder = 1

    for v57, v58 in t8 do
        t9[v57] = v58
    end

    if v56 ~= nil then
        local function v59(p16) -- line: 352
            return string.lower(p16.component) == "uipadding"
        end

        local v60

        for v61, v62 in v56 do
            local _ = v61 - 1

            if v59(v62) == true then
                v60 = v62
                break
            end

            v60 = nil
        end

        v56 = v60
    end

    local v63 = not v56 and src.createElement("UIPadding", {
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 5),
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10)
    })
    local t11 = {
        src.createElement("UICorner", {
            CornerRadius = p1.CornerRadius or UDim.new(0, 5)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v64 = #t11

    if v63 then
        t11[v64 + 1] = v63
    end

    local v65 = #t11
    local v66 = p1.ShowImage ~= nil and src.createFragment({
        UserAvatar = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Image = v9,
            ImageTransparency = v11 and 0 or 0.6,
            BackgroundColor3 = if p1.BackgroundColor3 then ColorUtil.darken(p1.BackgroundColor3, 0.2) else Theme.interactionPrimary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            })
        })
    })

    if v66 then
        t11[v65 + 1] = v66
    end

    local v67 = #t11
    local v68 = p1.HideSearchIcon ~= true

    if v68 then
        local t14 = {
            Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.85 or 0.75)
        }
        local CustomSearchIcon = p1.CustomSearchIcon

        t14.Image = if CustomSearchIcon == nil then ImageId.SEARCH_SOLID else CustomSearchIcon
        t14.ScaleType = "Fit"
        t14.SizeConstraint = "RelativeYY"
        t14.ImageTransparency = 0.1
        t14.BackgroundTransparency = 1
        t14.LayoutOrder = 2
        v68 = src.createElement("ImageLabel", t14)
    end

    if v68 then
        t11[v67 + 1] = v68
    end

    local v69 = #t11
    local _UDim2 = UDim2
    local v70 = 0.95 - (if p1.HideSearchIcon then -0.05 else 0)
    local ShowImage = p1.ShowImage
    local t15 = {
        Size = _UDim2.fromScale(v70 - (ShowImage ~= 0 and ShowImage == ShowImage and not not ShowImage and -0.05 or 0), 1),
        BackgroundTransparency = 1,
        LayoutOrder = 3
    }

    t11[v69 + 1] = src.createElement("Frame", t15, {
        src.createElement("TextBox", {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromScale(1, 1),
            Text = "",
            PlaceholderText = p1.PlaceHolderText,
            BackgroundTransparency = 1,
            BackgroundColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            PlaceholderColor3 = Color3.fromRGB(161, 161, 161),
            TextScaled = true,
            Font = Enum.Font.Roboto,
            ClearTextOnFocus = false,
            [src.Ref] = v16.value,
            AutoLocalize = false,
            ZIndex = 2,
            [src.Change.Text] = v38,
            [src.Event.FocusLost] = v51,
            [src.Event.Focused] = p1.OnFocused
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            TextTransparency = 0.7,
            RichText = true,
            AutoLocalize = false,
            ZIndex = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromScale(1, 1),
            Text = v7,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            Font = Enum.Font.Roboto,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })

    local v71 = p1[src.Children]

    if v71 then
        for v72, v73 in v71 do
            if type(v72) == "number" then
                t11[v69 + 1 + v72] = v73
            else
                t11[v72] = v73
            end
        end
    end

    return src.createFragment({
        AutoCompleteSearchbar = src.createElement("Frame", t9, t11)
    })
end

return {
    SearchbarShowImageFunc = self,
    AutoCompleteSearchbar = src2.new(src)(v4)
}

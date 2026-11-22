-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ButtonComponent, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.ButtonComponent, out.ColorUtil, out.DeviceUtil
local ScaleComponent, WidgetComponent = out.ScaleComponent, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local Searchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "searchbar").Searchbar
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "command-menu-categories")
local ALL_COMMANDS_CATEGORY, COMMAND_MENU_CATEGORY_ORDER = v1.ALL_COMMANDS_CATEGORY, v1.COMMAND_MENU_CATEGORY_ORDER
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "command-menu-types")
local CommandMenuArgumentType, commandMenuEntryComesBefore = v2.CommandMenuArgumentType, v2.commandMenuEntryComesBefore
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CommandMenuDropdown = RuntimeLib.import(script, script.Parent, "command-menu-dropdown").CommandMenuDropdown
local CommandMenuNavigation = RuntimeLib.import(script, script.Parent, "command-menu-navigation").CommandMenuNavigation
local v3 = Theme.widgetSize.Y.Offset + 70
local v4 = UDim2.fromOffset(Theme.widgetSize.X.Offset, v3)
local v5 = Vector2.new(Theme.widgetScaleComponentMaxSize.X, Theme.widgetScaleComponentMaxSize.Y * (v3 / Theme.widgetSize.Y.Offset))

local function getCommandSearchRank(p1, p2) -- line: 30
    if #p2 == 0 or string.lower(p1.primaryAlias) == p2 then
        return 0
    end

    local t1 = {
        p1.primaryAlias
    }
    local v6 = #t1
    local aliases = p1.aliases

    table.move(aliases, 1, #aliases, v6 + 1, t1)

    local function v7(p3) -- line: 38
        return string.lower(p3)
    end

    local v8 = table.create(#t1)

    for v9, v10 in t1 do
        local _ = v9 - 1

        v8[v9] = string.lower(v10)
    end

    if table.find(v8, p2) ~= nil then
        return 1
    end

    local v11 = false

    for v12, v13 in v8 do
        local _ = v12 - 1

        if string.sub(v13, 1, #p2) == p2 then
            v11 = true
            break
        end
    end

    if v11 then
        return 2
    end

    local v15 = false

    for v16, v17 in v8 do
        local _ = v16 - 1

        if string.find(v17, p2, 1, true) ~= nil then
            v15 = true
            break
        end
    end

    if v15 then
        return 3
    end

    local v18 = string.lower(p1.description .. " " .. p1.category)

    if string.find(v18, p2, 1, true) == nil then
        return -1
    end

    return 4
end

local function CommandListButton(p4) -- line: 87
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), src (copy), Theme (copy)
    return src.createFragment({
        [p4.command.primaryAlias] = src.createElement(ButtonComponent, {
            Text = "",
            Size = UDim2.new(1, -8, 0, 58),
            LayoutOrder = p4.layoutOrder,
            BackgroundColor3 = if p4.selected then Theme.buttonPrimary else Theme.backgroundTertiaryCard,
            BackgroundTransparency = p4.selected and 0 or 0.15,
            CornerRadius = UDim.new(0, 6),
            GamepadShouldAutoSelect = p4.autoSelect,
            OnClick = p4.onSelect
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 7),
                PaddingBottom = UDim.new(0, 7),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("TextLabel", {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextSize = 17,
                Size = UDim2.new(1, 0, 0, 23),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                Text = "/" .. p4.command.primaryAlias,
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd
            }),
            src.createElement("TextLabel", {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                TextSize = 13,
                TextTransparency = 0.15,
                Size = UDim2.new(1, 0, 0, 18),
                Font = Enum.Font.Roboto,
                Text = p4.command.category,
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd
            })
        })
    })
end

local function v19(p5, p6) -- line: 137
    -- upvalues: ColorUtil (copy), src (copy), Theme (copy)
    local useValue, useEffect = p6.useValue, p6.useEffect
    local argument = p5.argument

    if argument ~= nil then
        argument = argument.name
    end

    if argument == nil then
        argument = "Value"
    end

    local argument2 = p5.argument

    if argument2 ~= nil then
        argument2 = argument2.optional
    end

    local v20 = argument .. (if argument2 then " (optional)" else "")
    local v21 = useValue(src.createRef())

    useEffect(function() -- line: 154
        -- upvalues: p5 (copy), v21 (copy)
        return p5.navigation:register(p5.order, {
            ref = v21.value,
            onSubmit = function() -- onSubmit | line: 157
                -- upvalues: p5 (copy)
                return p5.navigation:move(p5.order, 1)
            end
        })
    end, {
        p5.navigation,
        p5.order
    })

    return src.createElement("TextBox", {
        [src.Ref] = v21.value,
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Theme.interactionPrimary,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Font = Enum.Font.Roboto,
        MultiLine = false,
        PlaceholderText = v20,
        PlaceholderColor3 = Theme.textSecondary,
        Text = p5.value,
        TextColor3 = ColorUtil.WHITE,
        TextSize = 16,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Selectable = true,
        [src.Event.Focused] = function() -- line: 179
            -- upvalues: p5 (copy)
            return p5.navigation:setActive(p5.order)
        end,
        [src.Event.FocusLost] = function(_, p8) -- line: 182
            -- upvalues: p5 (copy)
            if p8 then
                p5.navigation:move(p5.order, 1)
            end
        end,
        [src.Change.Text] = function(p9) -- line: 187
            -- upvalues: p5 (copy)
            if #p9.Text > 256 then
                p9.Text = string.sub(p9.Text, 1, 256)
            end

            p5.onChanged(p9.Text)
        end
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 12)
        })
    })
end

local v22 = src2.new(src)(v19)

local function ArgumentInput(p10) -- line: 204
    -- upvalues: KnitClient (copy), src (copy), Players (copy), CommandMenuArgumentType (copy), Theme (copy), CommandMenuDropdown (copy), v22 (copy)
    local v23 = p10.argument.name .. (if p10.argument.optional then " (optional)" else "")
    local v24, v25

    if not p10.argument.options or #p10.argument.options == 0 then
        v25 = true
    else
        if p10.argument.optional then
            v24 = {
                ""
            }

            local v26 = #v24
            local options = p10.argument.options

            table.move(options, 1, #options, v26 + 1, v24)
        else
            v24 = p10.argument.options
        end

        v25 = false
    end

    local v27

    if v25 then
        if p10.argument.type == CommandMenuArgumentType.PLAYER then
            local t5 = {}
            local t6 = {}
            local t7 = {}

            for _, v28 in p10.argument.targetSelectors or {} do
                if v28 == "@t" or v28 == "@team" then
                    for _, v29 in KnitClient.Controllers.TeamController:getTeams() do
                        local v30 = v28 .. ":" .. string.gsub(v29.name, " ", "_")

                        table.insert(t5, v30)
                        t6[v30] = "Team: " .. v29.name
                        t7[v30] = {
                            v29.name
                        }
                    end
                else
                    table.insert(t5, v28)

                    if v28 == "@s" then
                        t6[v28] = "Yourself"
                        t7[v28] = { "self", "yourself" }
                    elseif v28 == "@a" then
                        t6[v28] = "All players"
                        t7[v28] = { "all", "all players" }
                    else
                        t6[v28] = v28
                    end
                end
            end

            for _, player in Players:GetPlayers() do
                table.insert(t5, player.Name)
                t6[player.Name] = if player.DisplayName == player.Name then player.Name else player.DisplayName .. " (@" .. player.Name .. ")"

                if player.DisplayName ~= player.Name then
                    t7[player.Name] = { player.DisplayName }
                end
            end

            local t8 = {
                navigation = p10.navigation,
                order = p10.order
            }
            local t9 = t5

            if p10.argument.optional then
                t9 = {
                    ""
                }

                local v32 = #t9

                table.move(t5, 1, #t5, v32 + 1, t9)
            end

            t8.items = t9
            t8.placeholder = "Search players"

            local v33

            if #p10.value > 0 then
                v33 = t6[p10.value]

                if v33 == nil then
                    v33 = p10.value
                end
            else
                v33 = "Select player or group"
            end

            t8.text = v33
            t8.onChanged = p10.onChanged

            t8.describeItem = function(p11) -- line: 294
                -- upvalues: t6 (copy), t7 (copy)
                local v34

                if #p11 > 0 then
                    v34 = t6[p11]

                    if v34 == nil then
                        v34 = p11
                    end
                else
                    v34 = "None"
                end

                return {
                    displayName = v34,
                    aliases = t7[p11]
                }
            end

            v27 = src.createElement(CommandMenuDropdown, t8)
        else
            local t11 = {}

            for v35, v36 in p10 do
                t11[v35] = v36
            end

            v27 = src.createElement(v22, t11)
        end
    else
        v27 = src.createElement(CommandMenuDropdown, {
            navigation = p10.navigation,
            order = p10.order,
            items = v24,
            placeholder = "Search " .. p10.argument.name,
            onChanged = p10.onChanged,
            text = if #p10.value > 0 then p10.value elseif p10.argument.optional then "None" else "Select " .. p10.argument.name
        })
    end

    return src.createFragment({
        [p10.argument.name .. "-" .. tostring(p10.layoutOrder)] = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 68),
            LayoutOrder = p10.layoutOrder
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("TextLabel", {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 24),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                Text = v23,
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("Frame", {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 42)
            }, { v27 })
        })
    })
end

local function isFixedArgument(p12) -- line: 352
    -- upvalues: CommandMenuArgumentType (copy)
    local v37 = not p12.optional and p12.type == CommandMenuArgumentType.STRING

    if not v37 then
        return v37
    end

    local options = p12.options

    if options ~= nil then
        options = #options
    end

    return options == 1
end

local function formatSignature(p13, p14) -- line: 363
    -- upvalues: CommandMenuArgumentType (copy)
    local function v38(p15) -- line: 365
        -- upvalues: CommandMenuArgumentType (copy)
        local v39 = not p15.optional and p15.type == CommandMenuArgumentType.STRING

        if v39 then
            local options = p15.options

            if options ~= nil then
                options = #options
            end

            v39 = options == 1
        end

        if v39 then
            return p15.options[1]
        end

        if p15.optional then
            return "[" .. p15.name .. "]"
        end

        return "<" .. p15.name .. ">"
    end

    local v40 = table.create(#p14)

    for v41, v42 in p14 do
        local _ = v41 - 1
        local v43 = not v42.optional and v42.type == CommandMenuArgumentType.STRING

        if v43 then
            local options = v42.options

            if options ~= nil then
                options = #options
            end

            v43 = options == 1
        end

        if v43 then
            v40[v41] = v42.options[1]
        elseif v42.optional then
            v40[v41] = "[" .. v42.name .. "]"
        else
            v40[v41] = "<" .. v42.name .. ">"
        end
    end

    local v44 = table.concat(v40, " ")

    return "/" .. p13.primaryAlias .. (if #v44 > 0 then " " .. v44 else "")
end

local function defaultValues(p16) -- line: 380
    local function v45(p17) -- line: 382
        if p17.optional then
            return ""
        end

        local options = p17.options

        if options ~= nil then
            options = options[1]
        end

        if options == nil then
            options = ""
        end

        return options
    end

    local v46 = table.create(#p16)

    for v47, v48 in p16 do
        local _ = v47 - 1
        local options

        if v48.optional then
            options = ""
        else
            options = v48.options

            if options ~= nil then
                options = options[1]
            end

            if options == nil then
                options = ""
            end
        end

        v46[v47] = options
    end

    return v46
end

local function buildRawArguments(p18, p19) -- line: 407
    local v49 = #p19 - 1
    local v50 = v49

    while true do
        local v51 = v49 >= 0 and #p19[v49 + 1] == 0

        if v51 then
            local v52 = p18[v49 + 1]

            if v52 ~= nil then
                v52 = v52.optional
            end

            v51 = v52
        end

        if v51 then
            v49 -= 1
            v50 = v49
            continue
        end

        break
    end

    local t14 = {}
    local n1 = 0

    for v53, v54 in p19 do
        if v53 - 1 <= v50 == true then
            n1 += 1
            t14[n1] = v54
        end
    end

    return table.concat(t14, " ")
end

local function validateArguments(p20, p21) -- line: 439
    -- upvalues: CommandMenuArgumentType (copy)
    local n2 = 0
    local v55 = false
    local v56

    while true do
        if v55 then
            n2 += 1
        else
            v55 = true
        end

        if not (n2 < #p20) then
            return nil
        end

        v56 = p20[n2 + 1]

        local v57 = p21[n2 + 1]

        if v57 == nil then
            v57 = ""
        end

        if v56.optional or #v57 ~= 0 then
            if v56.type == CommandMenuArgumentType.NUMBER and #v57 > 0 and tonumber(v57) == nil then
                return v56.name .. " must be a number."
            end

            if #v57 == 0 then
                local v58 = n2 + 1
                local v59 = false

                while true do
                    if v59 then
                        v58 += 1
                    else
                        v59 = true
                    end

                    if v58 < #p21 then
                        local v60 = p21[v58 + 1]

                        if v60 == nil then
                            v60 = ""
                        end

                        if #v60 > 0 then
                            return "Enter " .. v56.name .. " before later arguments."
                        end

                        continue
                    end

                    break
                end
            end

            continue
        end

        break
    end

    return "Enter " .. v56.name .. "."
end

local function v61(p22, p23) -- line: 491
    -- upvalues: RuntimeLib (copy), Flamework (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), ColorUtil (copy), src (copy), CommandMenuArgumentType (copy), Theme (copy), CommandMenuDropdown (copy), ArgumentInput (copy), formatSignature (copy), defaultValues (copy), buildRawArguments (copy), validateArguments (copy)
    local useEffect, useState, useValue = p23.useEffect, p23.useState, p23.useValue
    local v62, v63 = useState(0)
    local v64, v65 = useState((defaultValues(p22.command.signatures[1] or {})))
    local v66, v67 = useState(false)
    local v68, v69 = useState(nil)
    local v70 = useValue(0)
    local v71 = useValue(true)
    local v72 = useValue(false)
    local v73 = useValue(nil)
    local v74 = useValue(src.createRef())
    local v75 = p22.command.signatures[v62 + 1] or {}
    local v76 = #v75 ~= 0

    local function v77(p24, p25) -- line: 506
        return {
            argument = p24,
            index = p25
        }
    end

    local v78 = table.create(#v75)

    for v79, v80 in v75 do
        v78[v79] = {
            argument = v80,
            index = v79 - 1
        }
    end

    local function v81(p26) -- line: 518
        -- upvalues: CommandMenuArgumentType (copy)
        local argument = p26.argument
        local v82 = not argument.optional and argument.type == CommandMenuArgumentType.STRING

        if v82 then
            local options = argument.options

            if options ~= nil then
                options = #options
            end

            v82 = options == 1
        end

        return not v82
    end

    local t15 = {}
    local n3 = 0

    for v83, v84 in v78 do
        local _ = v83 - 1
        local argument = v84.argument
        local v85 = not argument.optional and argument.type == CommandMenuArgumentType.STRING

        if v85 then
            local options = argument.options

            if options ~= nil then
                options = #options
            end

            v85 = options == 1
        end

        if not v85 == true then
            n3 += 1
            t15[n3] = v84
        end
    end

    local v86 = if #p22.command.signatures > 1 then 3 else 2
    local v87 = v86 + #t15

    useEffect(function() -- line: 535
        -- upvalues: v70 (copy), v71 (copy), v73 (copy)
        return function() -- line: 536
            -- upvalues: v70 (copy), v71 (copy), v73 (copy)
            v71.value = false
            v70.value += 1

            local value = v73.value

            if value ~= nil then
                value:cancel()
            end

            v73.value = nil
        end
    end, {})
    useEffect(function() -- line: 546
        -- upvalues: p22 (copy), v63 (copy), v65 (copy), v67 (copy), v69 (copy), v70 (copy), v72 (copy), v73 (copy), defaultValues (copy)
        v70.value += 1

        local value = v73.value

        if value ~= nil then
            value:cancel()
        end

        v73.value = nil
        v67(false)
        v72.value = false
        v63(0)
        v65((defaultValues(p22.command.signatures[1] or {})))
        v69(nil)
    end, { p22.command.primaryAlias })

    local function v88(p27) -- line: 559
        -- upvalues: p22 (copy), v63 (copy), v65 (copy), v69 (copy), defaultValues (copy)
        v63(p27)
        v65((defaultValues(p22.command.signatures[p27 + 1] or {})))
        v69(nil)
    end

    local v89, v90

    if v76 then
        v90 = validateArguments(v75, v64)
        v89 = buildRawArguments(v75, v64)
    else
        v89 = ""
    end

    local v91 = "/" .. p22.command.primaryAlias .. (if #v89 > 0 then " " .. v89 else "")
    local v92 = if #p22.command.description > 0 then p22.command.description elseif v76 then formatSignature(p22.command, v75) else "Run /" .. p22.command.primaryAlias .. "."

    local function v93() -- line: 568
        -- upvalues: p22 (copy), v67 (copy), v69 (copy), v70 (copy), v71 (copy), v72 (copy), v73 (copy), v89 (ref), v90 (ref), RuntimeLib (copy), Flamework (copy)
        local v94 = v72.value or v90

        if v94 ~= "" and v94 then
            return nil
        end

        v72.value = true
        v70.value += 1

        local value = v70.value

        v67(true)
        v69(nil)

        local v95 = p22.onExecute(p22.command.primaryAlias, v89):andThen(function(p28) -- line: 579
            -- upvalues: value (copy), v69 (copy), v70 (copy), v71 (copy), Flamework (copy)
            if not v71.value or value ~= v70.value then
                return nil
            end

            if not p28.success then
                v69(p28.error)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = p28.error
                })
            end
        end):catch(function(p29) -- line: 590
            -- upvalues: value (copy), v69 (copy), v70 (copy), v71 (copy), Flamework (copy)
            if not v71.value or value ~= v70.value then
                return nil
            end

            local v96 = "Unable to run command: " .. tostring(p29)

            v69(v96)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = v96
            })
        end):finally(function() -- line: 599
            -- upvalues: value (copy), v67 (copy), v70 (copy), v71 (copy), v72 (copy), v73 (copy)
            if not v71.value or value ~= v70.value then
                return
            end

            v73.value = nil
            v72.value = false
            v67(false)
        end)

        v73.value = if v95:getStatus() ~= RuntimeLib.Promise.Status.Started then nil else v95
    end

    useEffect(function() -- line: 608
        -- upvalues: p22 (copy), v74 (copy), v87 (copy), v93 (copy)
        return p22.navigation:register(v87, {
            ref = v74.value,
            onSubmit = v93
        })
    end, { v87, v93 })

    local t16 = {
        BackgroundTransparency = 1,
        SelectionGroup = true,
        Size = UDim2.fromScale(1, 1)
    }
    local t17 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v97 = #t17
    local v98 = p22.isMobile and src.createElement(ButtonComponent, {
        LayoutOrder = 0,
        Text = "‹ Commands",
        TextSize = 16,
        GamepadShouldAutoSelect = true,
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = Theme.interactionPrimary,
        CornerRadius = UDim.new(0, 6),
        OnClick = p22.onBack
    })

    if v98 then
        t17[v97 + 1] = v98
    end

    local v99 = #t17

    t17[v99 + 1] = src.createElement("Frame", {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 74)
    }, {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 25,
            Size = UDim2.new(1, 0, 0, 34),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            Text = "/" .. p22.command.primaryAlias,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 14,
            TextWrapped = true,
            Position = UDim2.new(0, 0, 0, 35),
            Size = UDim2.new(1, 0, 0, 34),
            Font = Enum.Font.Roboto,
            Text = v92,
            TextColor3 = Theme.textSecondary,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top
        })
    })

    local t18 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 22),
        Font = Enum.Font.Roboto
    }

    if #p22.command.aliases > 1 then
        local aliases = p22.command.aliases

        local function v100(p30) -- line: 677
            return "/" .. p30
        end

        local v101 = table.create(#aliases)

        for v102, v103 in aliases do
            local _ = v102 - 1

            v101[v102] = "/" .. v103
        end

        t18.Text = "Aliases: " .. table.concat(v101, ", ")
    else
        t18.Text = "Category: " .. p22.command.category
    end

    t18.TextColor3 = Theme.textSecondary
    t18.TextSize = 13
    t18.TextTransparency = 0.2
    t18.TextTruncate = Enum.TextTruncate.AtEnd
    t18.TextXAlignment = Enum.TextXAlignment.Left
    t17[v99 + 2] = src.createElement("TextLabel", t18)

    local v104 = #p22.command.signatures > 1

    if v104 then
        local t19 = {
            order = 2,
            layoutOrder = 3,
            placeholder = "Search command formats",
            navigation = p22.navigation,
            text = formatSignature(p22.command, v75)
        }
        local signatures = p22.command.signatures

        local function v105(_, p32) -- line: 707
            return (tostring(p32))
        end

        local v106 = table.create(#signatures)

        for v107, _ in signatures do
            v106[v107] = tostring(v107 - 1)
        end

        t19.items = v106

        t19.describeItem = function(p33) -- line: 717
            -- upvalues: p22 (copy), formatSignature (copy)
            return {
                displayName = formatSignature(p22.command, p22.command.signatures[tonumber(p33) + 1]),
                aliases = { (formatSignature(p22.command, p22.command.signatures[tonumber(p33) + 1])) }
            }
        end

        t19.onChanged = function(p34) -- line: 723
            -- upvalues: v88 (copy)
            local v109 = tonumber(p34)

            if v109 == nil then
                v109 = 0
            end

            return v88(v109)
        end

        v104 = src.createFragment({
            [p22.command.primaryAlias .. "-" .. tostring(v62)] = src.createElement(CommandMenuDropdown, t19)
        })
    end

    if v104 then
        t17[v99 + 3] = v104
    end

    local v110 = #t17
    local v111

    if v76 then
        local function v112(p35, p36) -- line: 740
            -- upvalues: p22 (copy), v64 (copy), v65 (copy), v69 (copy), v86 (copy), src (copy), ArgumentInput (copy)
            local argument, index = p35.argument, p35.index
            local t20 = {
                navigation = p22.navigation,
                order = v86 + p36,
                argument = argument
            }
            local v113 = v64[index + 1]

            t20.value = if v113 == nil then "" else v113
            t20.layoutOrder = index

            t20.onChanged = function(p37) -- line: 754
                -- upvalues: index (copy), v64 (copy), v65 (copy), v69 (copy)
                local t21 = {}
                local v114 = #t21

                table.move(v64, 1, #v64, v114 + 1, t21)
                t21[index + 1] = p37
                v65(t21)
                v69(nil)
            end

            return src.createElement(ArgumentInput, t20)
        end

        local v115 = table.create(#t15)

        for v116, v117 in t15 do
            v115[v116] = v112(v117, v116 - 1, t15)
        end

        local t22 = {
            ScrollingFrameProps = {
                LayoutOrder = 4,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, p22.isMobile and -340 or -300)
            }
        }
        local t24 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 7)
            }),
            src.createElement("UIPadding", {
                PaddingRight = UDim.new(0, 8)
            })
        }
        local v118 = #t24

        for v119, v120 in v115 do
            t24[v118 + v119] = v120
        end

        v111 = src.createFragment({
            [p22.command.primaryAlias .. "-" .. tostring(v62) .. "-arguments"] = src.createElement(AutoCanvasScrollingFrame, t22, t24)
        })
    else
        v111 = src.createElement("Frame", {
            LayoutOrder = 4,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, p22.isMobile and -340 or -300)
        })
    end

    t17[v110 + 1] = v111

    local v121 = #t17
    local t26 = {
        LayoutOrder = 5,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 138)
    }
    local t27 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Text = "Command string",
            TextSize = 14,
            Size = UDim2.new(1, 0, 0, 24),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Theme.textSecondary,
            TextXAlignment = Enum.TextXAlignment.Left
        }),
        src.createElement("TextBox", {
            LayoutOrder = 2,
            BorderSizePixel = 0,
            AutoLocalize = false,
            ClearTextOnFocus = false,
            MultiLine = false,
            Selectable = true,
            TextEditable = false,
            TextSize = 14,
            Size = UDim2.new(1, 0, 0, 38),
            BackgroundColor3 = Theme.backgroundTertiaryCard,
            Font = Enum.Font.Code,
            Text = v91,
            TextColor3 = Theme.textSecondary,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            })
        })
    }
    local v122 = #t27
    local t28 = {
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 16),
        Font = Enum.Font.Roboto
    }

    if v68 == nil then
        v68 = if v90 ~= nil then v90 else ""
    end

    t28.Text = v68
    t28.TextColor3 = Theme.backgroundError
    t28.TextSize = 13
    t28.TextTruncate = Enum.TextTruncate.AtEnd
    t28.TextXAlignment = Enum.TextXAlignment.Left
    t27[v122 + 1] = src.createElement("TextLabel", t28)
    t27[v122 + 2] = src.createElement(ButtonComponent, {
        [src.Ref] = v74.value,
        Size = UDim2.new(1, 0, 0, 42),
        LayoutOrder = 4,
        BackgroundColor3 = Theme.buttonPrimary,
        CornerRadius = UDim.new(0, 6),
        Disabled = v66 or v90 ~= nil,
        Loading = v66,
        Text = "RUN COMMAND",
        TextSize = 17,
        OnClick = v93
    })
    t17[v121 + 1] = src.createElement("Frame", t26, t27)

    return src.createElement("Frame", t16, t17)
end

local v124 = src2.new(src)(v61)

local function v125(p38, p39) -- line: 887
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), DeviceUtil (copy), ScaleComponent (copy), WidgetComponent (copy), KnitClient (copy), src (copy), UserInputService (copy), Searchbar (copy), ALL_COMMANDS_CATEGORY (copy), COMMAND_MENU_CATEGORY_ORDER (copy), commandMenuEntryComesBefore (copy), Theme (copy), CommandMenuDropdown (copy), CommandMenuNavigation (copy), v4 (copy), v5 (copy), getCommandSearchRank (copy), CommandListButton (copy), v124 (copy)
    local useEffect, useState, v126 = p39.useEffect, p39.useState, p39.useValue
    local ChatController = KnitClient.Controllers.ChatController
    local v127, v128 = useState(p38.Catalog or ChatController:getCommandCatalog())
    local v129, v130 = useState(if p38.Catalog == nil then ChatController:getCommandCatalogLoadState() else "ready")
    local v131, v132 = useState("")
    local v133, v134 = useState(ALL_COMMANDS_CATEGORY)
    local v135 = v127[1]

    if v135 ~= nil then
        v135 = v135.primaryAlias
    end

    local v136, v137 = useState(v135)
    local v138, v139 = useState(false)
    local v140 = DeviceUtil.isSmallScreen()

    if v140 == nil then
        v140 = false
    end

    local v141 = v126(src.createRef())
    local v142 = v126(src.createRef())
    local v143 = v126(src.createRef())
    local v144 = v126(CommandMenuNavigation.new(v141.value))

    useEffect(function() -- line: 911
        -- upvalues: p38 (copy), v144 (copy), UserInputService (copy)
        local connection = UserInputService.InputBegan:Connect(function(p40, p41) -- line: 912
            -- upvalues: v144 (copy)
            return v144.value:handleInput(p40, p41)
        end)

        if p38.FocusSearch then
            v144.value:focus(0)
        end

        return function() -- line: 918
            -- upvalues: connection (copy), v144 (copy)
            connection:Disconnect()
            v144.value:destroy()
        end
    end, {})
    useEffect(function() -- line: 923
        -- upvalues: p38 (copy), ChatController (copy), v128 (copy), v130 (copy)
        if p38.Catalog == nil then
            v128(ChatController:getCommandCatalog())
            v130(ChatController:getCommandCatalogLoadState())

            local connection = ChatController.commandCatalogUpdated:Connect(function(p42) -- line: 931
                -- upvalues: v128 (copy)
                return v128(p42)
            end)
            local connection2 = ChatController.commandCatalogLoadStateUpdated:Connect(v130)

            return function() -- line: 935
                -- upvalues: connection (copy), connection2 (copy)
                connection:Disconnect()
                connection2:Disconnect()
            end
        end

        v128(p38.Catalog)
        v130("ready")

        return nil
    end, { p38.Catalog })
    useEffect(function() -- line: 940
        -- upvalues: KnitClient (copy)
        return function() -- line: 941
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
        end
    end, {})

    v126 = function(p43) -- line: 945
        -- upvalues: v127 (copy), ALL_COMMANDS_CATEGORY (copy)
        local v145 = p43 == ALL_COMMANDS_CATEGORY

        if not v145 then
            v145 = false

            for v146, v147 in v127 do
                local _ = v146 - 1

                if v147.category == p43 then
                    v145 = true
                    break
                end

                v145 = false
            end
        end

        return v145
    end

    local t30 = {}
    local n4 = 0

    for v148, v149 in COMMAND_MENU_CATEGORY_ORDER do
        if v126(v149, v148 - 1, COMMAND_MENU_CATEGORY_ORDER) == true then
            n4 += 1
            t30[n4] = v149
        end
    end

    useEffect(function() -- line: 975
        -- upvalues: v127 (copy), v133 (copy), v134 (copy), ALL_COMMANDS_CATEGORY (copy)
        local v150 = v133 ~= ALL_COMMANDS_CATEGORY

        if v150 then
            local v151 = false

            for v152, v153 in v127 do
                local _ = v152 - 1

                if v153.category == v133 then
                    v151 = true
                    break
                end
            end

            v150 = not v151
        end

        if v150 then
            v134(ALL_COMMANDS_CATEGORY)
        end
    end, { v127, v133 })

    local v154 = string.gsub(string.lower(v131), "^/", "")
    local t31 = {}
    local n5 = 0
    local v155, v156

    for v157, v158 in v127 do
        v155 = v157 - 1
        v156 = v133 == ALL_COMMANDS_CATEGORY or v158.category == v133

        if v156 == true then
            n5 += 1
            t31[n5] = v158
        end
    end

    local v159 = table.create(#t31)

    for v160, v161 in t31 do
        v155 = v160 - 1
        v159[v160] = {
            entry = v161,
            rank = getCommandSearchRank(v161, v154)
        }
    end

    n5 = function(p44) -- line: 1022
        return p44.rank >= 0
    end

    local t32 = {}
    local n6 = 0
    local v162

    for v163, v164 in v159 do
        v162 = v163 - 1

        if v164.rank >= 0 == true then
            n6 += 1
            t32[n6] = v164
        end
    end

    v159 = function(p45, p46) -- line: 1036
        -- upvalues: commandMenuEntryComesBefore (copy)
        if p45.rank == p46.rank then
            return (commandMenuEntryComesBefore(p45.entry, p46.entry))
        end

        return p45.rank < p46.rank
    end

    table.sort(t32, v159)

    v159 = function(p47) -- line: 1040
        return p47.entry
    end

    local v165 = table.create(#t32)

    for v166, v167 in t32 do
        v162 = v166 - 1
        v165[v166] = v167.entry
    end

    local v168, v169

    for v170, v171 in v127 do
        v169 = v170 - 1

        if v171.primaryAlias == v136 == true then
            v168 = v171
            break
        end

        v168 = nil
    end

    if not v168 or table.find(v165, v168) == nil then
        v168 = v165[1]
    end

    local function v172() -- line: 1072
        -- upvalues: v139 (copy), v140 (ref), v144 (copy), v168 (ref)
        if not v168 then
            return nil
        end

        if v140 then
            v139(true)
        end

        v144.value:focus(2)
    end

    useEffect(function() -- line: 1081
        -- upvalues: v137 (copy), v142 (copy), v144 (copy), v165 (copy), v168 (ref), v172 (copy)
        return v144.value:register(0, {
            ref = v142.value,
            onSubmit = v172,
            onMove = function(p48) -- onMove | line: 1085
                -- upvalues: v137 (copy), v165 (copy), v168 (ref)
                local n7 = -1

                for v173, v174 in v165 do
                    local _ = v173 - 1
                    local primaryAlias = v174.primaryAlias
                    local v175 = v168

                    if v175 ~= nil then
                        v175 = v175.primaryAlias
                    end

                    if primaryAlias == v175 == true then
                        n7 = v173 - 1
                        break
                    end
                end

                local v179 = v165[math.clamp(n7 + p48, 0, (math.max(0, #v165 - 1))) + 1]

                if v179 then
                    v137(v179.primaryAlias)
                end
            end
        })
    end, { v165, v168 })
    useEffect(function() -- line: 1111
        -- upvalues: v143 (copy), v165 (copy), v168 (ref)
        local v180 = v143.value:getValue()
        local n8 = -1

        for v181, v182 in v165 do
            local _ = v181 - 1
            local primaryAlias = v182.primaryAlias
            local v183 = v168

            if v183 ~= nil then
                v183 = v183.primaryAlias
            end

            if primaryAlias == v183 == true then
                n8 = v181 - 1
                break
            end
        end

        if not v180 or n8 < 0 then
            return nil
        end

        local v184 = n8 * 64

        if v184 < v180.CanvasPosition.Y then
            v180.CanvasPosition = Vector2.new(0, v184)
        elseif v184 + 58 > v180.CanvasPosition.Y + v180.AbsoluteWindowSize.Y then
            v180.CanvasPosition = Vector2.new(0, v184 + 58 - v180.AbsoluteWindowSize.Y)
        end
    end, { v168, v165 })
    t32 = {
        [src.Ref] = v141.value,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = v4,
        BackgroundTransparency = 1
    }
    v135 = {
        src.createElement(ScaleComponent, {
            MaximumSize = v5,
            ScreenPadding = Theme.widgetScaleComponentScreenPadding
        })
    }
    v126 = #v135
    useEffect = {
        ClipsDescendents = false,
        Title = "Commands",
        AppId = p38.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1)
    }

    function useEffect.OnClose() -- line: 1162
        -- upvalues: p38 (copy), Flamework (copy), KnitClient (copy)
        KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p38.AppId)
    end

    useEffect.ContentUIPadding = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0, 12),
        PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12)
    })

    local t33 = {}
    local v185 = #t33

    v156 = not v140 or not v138

    local t34, v186, v187, t35, v188

    if v156 then
        local t36 = {
            BackgroundTransparency = 1,
            SelectionGroup = true,
            Size = if v140 then UDim2.fromScale(1, 1) else UDim2.new(0.38, -6, 1, 0)
        }

        v169 = src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })

        local v189 = src.createElement

        v186 = {
            PlaceHolderText = "Search commands",
            MaxCharLength = 50,
            TextBoxRef = v142.value,
            Size = UDim2.new(1, 0, 0, 38),
            InputText = v131,
            OnTextChange = v132
        }

        local v190 = v140

        function v186.OnFocusLost(_, p50) -- line: 1194
            -- upvalues: v139 (copy), v144 (copy), v168 (ref), v190 (copy)
            if not p50 or not v168 then
                return
            end

            if v190 then
                v139(true)
            end

            v144.value:focus(2)
        end

        v186.BarColor = Theme.interactionPrimary
        v186.CornerRadius = UDim.new(0, 6)
        t34 = {
            v169,
            (v189(Searchbar, v186))
        }
        t34[v133] = src.createElement(CommandMenuDropdown, {
            order = 1,
            height = 38,
            layoutOrder = 2,
            placeholder = "Search categories",
            navigation = v144.value,
            text = v133,
            items = t30,
            onChanged = v134
        })
        v169 = #t34

        v189 = function(p51, p52) -- line: 1215
            -- upvalues: v137 (copy), v139 (copy), v168 (ref), v190 (copy), src (copy), CommandListButton (copy)
            local t37 = {
                command = p51
            }
            local v191 = v168

            if v191 ~= nil then
                v191 = v191.primaryAlias
            end

            t37.selected = v191 == p51.primaryAlias
            t37.layoutOrder = p52
            t37.autoSelect = p52 == 0

            t37.onSelect = function() -- line: 1226
                -- upvalues: p51 (copy), v137 (copy), v139 (copy), v190 (copy)
                v137(p51.primaryAlias)

                if v190 then
                    v139(true)
                end
            end

            return src.createElement(CommandListButton, t37)
        end

        local v192 = table.create(#v165)

        for v193, v194 in v165 do
            v192[v193] = v189(v194, v193 - 1, v165)
        end

        v189 = {
            ScrollingFrameRef = v143.value,
            ScrollingFrameProps = {
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, -92)
            }
        }
        v186 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 6)
            }),
            src.createElement("UIPadding", {
                PaddingRight = UDim.new(0, 8)
            })
        }
        v187 = #v186

        for v195, v196 in v192 do
            v186[v187 + v195] = v196
        end

        v187 = #v186
        v192 = #v165 == 0

        if v192 then
            local t38 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 100)
            }

            t35 = {}

            local v197 = src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 8)
            })
            local createElement = src.createElement
            local t39 = {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextSize = 15,
                TextWrapped = true,
                Size = UDim2.new(1, 0, 0, 50),
                Font = Enum.Font.Roboto
            }

            if #v127 == 0 then
                if v129 == "failed" then
                    t39.Text = "Unable to load accessible commands."
                elseif v129 == "ready" then
                    t39.Text = "No accessible commands."
                else
                    t39.Text = "Loading accessible commands…"
                end
            else
                t39.Text = "No matching commands."
            end

            t39.TextColor3 = Theme.textSecondary

            local t40 = t35
            local t41 = {
                v197,
                createElement("TextLabel", t39)
            }

            for v198, v199 in t41 do
                t40[v198] = v199
            end

            v197 = #t35

            if #v127 == 0 and v129 == "failed" and p38.Catalog == nil then
                createElement = src.createElement
                t39 = {
                    LayoutOrder = 2,
                    Text = "RETRY",
                    TextSize = 15,
                    Size = UDim2.new(1, -16, 0, 36),
                    BackgroundColor3 = Theme.buttonPrimary,
                    CornerRadius = UDim.new(0, 6)
                }

                function t39.OnClick() -- line: 1295
                    -- upvalues: ChatController (copy)
                    return ChatController:refreshCommandCatalog()
                end

                createElement = createElement(ButtonComponent, t39)
            else
                createElement = false
            end

            if createElement then
                t35[v197 + 1] = createElement
            end

            v192 = src.createElement("Frame", t38, t35)
        end

        if v192 then
            v186[v187 + 1] = v192
        end

        t34[v169 + 1] = src.createElement(AutoCanvasScrollingFrame, v189, v186)
        v188 = src.createElement("Frame", t36, t34)
    else
        v188 = v156
    end

    t30 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }

    local t42 = {}

    v131 = #t42

    if v188 then
        t42[v131 + 1] = v188
    end

    v131 = #t42

    local v200

    if v168 then
        if not v140 or v138 then
            v200 = src.createElement
            t34 = {
                BackgroundTransparency = 0.65,
                BorderSizePixel = 0
            }

            if v140 then
                t34.Position = UDim2.fromScale(0, 0)
            else
                t34.Position = UDim2.new(0.38, 6, 0, 0)
            end

            if v140 then
                t34.Size = UDim2.fromScale(1, 1)
            else
                t34.Size = UDim2.new(0.62, -6, 1, 0)
            end

            t34.BackgroundColor3 = Theme.backgroundSecondary
            v169 = {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 7)
                }),
                (src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 12),
                    PaddingLeft = UDim.new(0, 14),
                    PaddingRight = UDim.new(0, 14)
                }))
            }
            v186 = v168.primaryAlias
            v187 = src.createElement
            t35 = {
                navigation = v144.value,
                command = v168,
                isMobile = v140
            }

            function t35.onBack() -- line: 1340
                -- upvalues: v139 (copy)
                return v139(false)
            end

            t35.onExecute = p38.OnExecute or function(p53, p54) -- line: 1343
                -- upvalues: ChatController (copy)
                return ChatController:executeCommand(p53, p54)
            end
            v169[v186] = v187(v124, t35)
            v200 = v200("Frame", t34, v169)
        else
            v200 = v138
        end
    else
        v200 = v168
    end

    if v200 then
        t42[v131 + 1] = v200
    end

    t33[v185 + 1] = src.createElement("Frame", t30, t42)
    v135[v126 + 1] = src.createElement(WidgetComponent, useEffect, t33)

    return src.createElement("Frame", t32, v135)
end

return {
    CommandMenu = src2.new(src)(v125)
}

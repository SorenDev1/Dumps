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

    local v9 = table.create(#t1)

    for v10, v11 in t1 do
        local _ = v10 - 1

        v9[v10] = string.lower(v11)
    end

    if table.find(v9, p2) ~= nil then
        return 1
    end

    local v12 = false

    for v13, v14 in v9 do
        local _ = v13 - 1

        if string.sub(v14, 1, #p2) == p2 then
            v12 = true
            break
        end
    end

    if v12 then
        return 2
    end

    local v16 = false

    for v17, v18 in v9 do
        local _ = v17 - 1

        if string.find(v18, p2, 1, true) ~= nil then
            v16 = true
            break
        end
    end

    if v16 then
        return 3
    end

    local v19 = string.lower(p1.description .. " " .. p1.category)

    if string.find(v19, p2, 1, true) == nil then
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

local function v20(p5, p6) -- line: 137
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

    local v21 = argument .. (if argument2 then " (optional)" else "")
    local v22 = useValue(src.createRef())

    useEffect(function() -- line: 154
        -- upvalues: p5 (copy), v22 (copy)
        return p5.navigation:register(p5.order, {
            ref = v22.value,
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
        [src.Ref] = v22.value,
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Theme.interactionPrimary,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Font = Enum.Font.Roboto,
        MultiLine = false,
        PlaceholderText = v21,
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

local v23 = src2.new(src)(v20)

local function ArgumentInput(p10) -- line: 204
    -- upvalues: KnitClient (copy), src (copy), Players (copy), CommandMenuArgumentType (copy), Theme (copy), CommandMenuDropdown (copy), v23 (copy)
    local v24 = p10.argument.name .. (if p10.argument.optional then " (optional)" else "")
    local v25, v26

    if not p10.argument.options or #p10.argument.options == 0 then
        v26 = true
    else
        if p10.argument.optional then
            v25 = {
                ""
            }

            local v27 = #v25
            local options = p10.argument.options

            table.move(options, 1, #options, v27 + 1, v25)
        else
            v25 = p10.argument.options
        end

        v26 = false
    end

    local v28

    if v26 then
        if p10.argument.type == CommandMenuArgumentType.PLAYER then
            local t5 = {}
            local t6 = {}
            local t7 = {}

            for _, v29 in p10.argument.targetSelectors or {} do
                if v29 == "@t" or v29 == "@team" then
                    for _, v30 in KnitClient.Controllers.TeamController:getTeams() do
                        local v31 = v29 .. ":" .. string.gsub(v30.name, " ", "_")

                        table.insert(t5, v31)
                        t6[v31] = "Team: " .. v30.name
                        t7[v31] = {
                            v30.name
                        }
                    end
                else
                    table.insert(t5, v29)

                    if v29 == "@s" then
                        t6[v29] = "Yourself"
                        t7[v29] = { "self", "yourself" }
                    elseif v29 == "@a" then
                        t6[v29] = "All players"
                        t7[v29] = { "all", "all players" }
                    else
                        t6[v29] = v29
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

                local v33 = #t9

                table.move(t5, 1, #t5, v33 + 1, t9)
            end

            t8.items = t9
            t8.placeholder = "Search players"

            local v34

            if #p10.value > 0 then
                v34 = t6[p10.value]

                if v34 == nil then
                    v34 = p10.value
                end
            else
                v34 = "Select player or group"
            end

            t8.text = v34
            t8.onChanged = p10.onChanged

            t8.describeItem = function(p11) -- line: 294
                -- upvalues: t6 (copy), t7 (copy)
                local v35

                if #p11 > 0 then
                    v35 = t6[p11]

                    if v35 == nil then
                        v35 = p11
                    end
                else
                    v35 = "None"
                end

                return {
                    displayName = v35,
                    aliases = t7[p11]
                }
            end

            v28 = src.createElement(CommandMenuDropdown, t8)
        else
            local t11 = {}

            for v36, v37 in p10 do
                t11[v36] = v37
            end

            v28 = src.createElement(v23, t11)
        end
    else
        v28 = src.createElement(CommandMenuDropdown, {
            navigation = p10.navigation,
            order = p10.order,
            items = v25,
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
                Text = v24,
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("Frame", {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 42)
            }, { v28 })
        })
    })
end

local function isFixedArgument(p12) -- line: 352
    -- upvalues: CommandMenuArgumentType (copy)
    local v38 = not p12.optional and p12.type == CommandMenuArgumentType.STRING

    if not v38 then
        return v38
    end

    local options = p12.options

    if options ~= nil then
        options = #options
    end

    return options == 1
end

local function formatSignature(p13, p14) -- line: 363
    -- upvalues: CommandMenuArgumentType (copy)
    local function v39(p15) -- line: 365
        -- upvalues: CommandMenuArgumentType (copy)
        local v40 = not p15.optional and p15.type == CommandMenuArgumentType.STRING

        if v40 then
            local options = p15.options

            if options ~= nil then
                options = #options
            end

            v40 = options == 1
        end

        if v40 then
            return p15.options[1]
        end

        if p15.optional then
            return "[" .. p15.name .. "]"
        end

        return "<" .. p15.name .. ">"
    end

    local v42 = table.create(#p14)

    for v43, v44 in p14 do
        local _ = v43 - 1
        local v45 = not v44.optional and v44.type == CommandMenuArgumentType.STRING

        if v45 then
            local options = v44.options

            if options ~= nil then
                options = #options
            end

            v45 = options == 1
        end

        if v45 then
            v42[v43] = v44.options[1]
        elseif v44.optional then
            v42[v43] = "[" .. v44.name .. "]"
        else
            v42[v43] = "<" .. v44.name .. ">"
        end
    end

    local v46 = table.concat(v42, " ")

    return "/" .. p13.primaryAlias .. (if #v46 > 0 then " " .. v46 else "")
end

local function defaultValues(p16) -- line: 380
    local function v47(p17) -- line: 382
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

    local v49 = table.create(#p16)

    for v50, v51 in p16 do
        local _ = v50 - 1
        local options

        if v51.optional then
            options = ""
        else
            options = v51.options

            if options ~= nil then
                options = options[1]
            end

            if options == nil then
                options = ""
            end
        end

        v49[v50] = options
    end

    return v49
end

local function buildRawArguments(p18, p19) -- line: 407
    local v52 = #p19 - 1
    local v53 = v52

    while true do
        local v54 = v52 >= 0 and #p19[v52 + 1] == 0

        if v54 then
            local v55 = p18[v52 + 1]

            if v55 ~= nil then
                v55 = v55.optional
            end

            v54 = v55
        end

        if v54 then
            v52 -= 1
            v53 = v52
            continue
        end

        break
    end

    local t14 = {}
    local n1 = 0

    for v56, v57 in p19 do
        if v56 - 1 <= v53 == true then
            n1 += 1
            t14[n1] = v57
        end
    end

    return table.concat(t14, " ")
end

local function validateArguments(p20, p21) -- line: 439
    -- upvalues: CommandMenuArgumentType (copy)
    local n2 = 0
    local v58 = false
    local v59

    while true do
        if v58 then
            n2 += 1
        else
            v58 = true
        end

        if not (n2 < #p20) then
            return nil
        end

        v59 = p20[n2 + 1]

        local v60 = p21[n2 + 1]

        if v60 == nil then
            v60 = ""
        end

        if v59.optional or #v60 ~= 0 then
            if v59.type == CommandMenuArgumentType.NUMBER and #v60 > 0 and tonumber(v60) == nil then
                return v59.name .. " must be a number."
            end

            if #v60 == 0 then
                local v61 = n2 + 1
                local v62 = false

                while true do
                    if v62 then
                        v61 += 1
                    else
                        v62 = true
                    end

                    if v61 < #p21 then
                        local v63 = p21[v61 + 1]

                        if v63 == nil then
                            v63 = ""
                        end

                        if #v63 > 0 then
                            return "Enter " .. v59.name .. " before later arguments."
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

    return "Enter " .. v59.name .. "."
end

local function v64(p22, p23) -- line: 491
    -- upvalues: RuntimeLib (copy), Flamework (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), ColorUtil (copy), src (copy), CommandMenuArgumentType (copy), Theme (copy), CommandMenuDropdown (copy), ArgumentInput (copy), formatSignature (copy), defaultValues (copy), buildRawArguments (copy), validateArguments (copy)
    local useEffect, useState, useValue = p23.useEffect, p23.useState, p23.useValue
    local v65, v66 = useState(0)
    local v67, v68 = useState((defaultValues(p22.command.signatures[1] or {})))
    local v69, v70 = useState(false)
    local v71, v72 = useState(nil)
    local v73 = useValue(0)
    local v74 = useValue(true)
    local v75 = useValue(false)
    local v76 = useValue(nil)
    local v77 = useValue(src.createRef())
    local v78 = p22.command.signatures[v65 + 1] or {}
    local v79 = #v78 ~= 0

    local function v80(p24, p25) -- line: 506
        return {
            argument = p24,
            index = p25
        }
    end

    local v82 = table.create(#v78)

    for v83, v84 in v78 do
        v82[v83] = {
            argument = v84,
            index = v83 - 1
        }
    end

    local function v85(p26) -- line: 518
        -- upvalues: CommandMenuArgumentType (copy)
        local argument = p26.argument
        local v86 = not argument.optional and argument.type == CommandMenuArgumentType.STRING

        if v86 then
            local options = argument.options

            if options ~= nil then
                options = #options
            end

            v86 = options == 1
        end

        return not v86
    end

    local t15 = {}
    local n3 = 0

    for v87, v88 in v82 do
        local _ = v87 - 1
        local argument = v88.argument
        local v89 = not argument.optional and argument.type == CommandMenuArgumentType.STRING

        if v89 then
            local options = argument.options

            if options ~= nil then
                options = #options
            end

            v89 = options == 1
        end

        if not v89 == true then
            n3 += 1
            t15[n3] = v88
        end
    end

    local v90 = if #p22.command.signatures > 1 then 3 else 2
    local v91 = v90 + #t15

    useEffect(function() -- line: 535
        -- upvalues: v73 (copy), v74 (copy), v76 (copy)
        return function() -- line: 536
            -- upvalues: v73 (copy), v74 (copy), v76 (copy)
            v74.value = false
            v73.value += 1

            local value = v76.value

            if value ~= nil then
                value:cancel()
            end

            v76.value = nil
        end
    end, {})
    useEffect(function() -- line: 546
        -- upvalues: p22 (copy), v66 (copy), v68 (copy), v70 (copy), v72 (copy), v73 (copy), v75 (copy), v76 (copy), defaultValues (copy)
        v73.value += 1

        local value = v76.value

        if value ~= nil then
            value:cancel()
        end

        v76.value = nil
        v70(false)
        v75.value = false
        v66(0)
        v68((defaultValues(p22.command.signatures[1] or {})))
        v72(nil)
    end, { p22.command.primaryAlias })

    local function v92(p27) -- line: 559
        -- upvalues: p22 (copy), v66 (copy), v68 (copy), v72 (copy), defaultValues (copy)
        v66(p27)
        v68((defaultValues(p22.command.signatures[p27 + 1] or {})))
        v72(nil)
    end

    local v93, v94

    if v79 then
        v94 = validateArguments(v78, v67)
        v93 = buildRawArguments(v78, v67)
    else
        v93 = ""
    end

    local v95 = "/" .. p22.command.primaryAlias .. (if #v93 > 0 then " " .. v93 else "")
    local v96 = if #p22.command.description > 0 then p22.command.description elseif v79 then formatSignature(p22.command, v78) else "Run /" .. p22.command.primaryAlias .. "."

    local function v97() -- line: 568
        -- upvalues: p22 (copy), v70 (copy), v72 (copy), v73 (copy), v74 (copy), v75 (copy), v76 (copy), v93 (ref), v94 (ref), RuntimeLib (copy), Flamework (copy)
        local v98 = v75.value or v94

        if v98 ~= "" and v98 then
            return nil
        end

        v75.value = true
        v73.value += 1

        local value = v73.value

        v70(true)
        v72(nil)

        local v99 = p22.onExecute(p22.command.primaryAlias, v93):andThen(function(p28) -- line: 579
            -- upvalues: value (copy), v72 (copy), v73 (copy), v74 (copy), Flamework (copy)
            if not v74.value or value ~= v73.value then
                return nil
            end

            if not p28.success then
                v72(p28.error)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = p28.error
                })
            end
        end):catch(function(p29) -- line: 590
            -- upvalues: value (copy), v72 (copy), v73 (copy), v74 (copy), Flamework (copy)
            if not v74.value or value ~= v73.value then
                return nil
            end

            local v100 = "Unable to run command: " .. tostring(p29)

            v72(v100)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = v100
            })
        end):finally(function() -- line: 599
            -- upvalues: value (copy), v70 (copy), v73 (copy), v74 (copy), v75 (copy), v76 (copy)
            if not v74.value or value ~= v73.value then
                return
            end

            v76.value = nil
            v75.value = false
            v70(false)
        end)

        v76.value = if v99:getStatus() ~= RuntimeLib.Promise.Status.Started then nil else v99
    end

    useEffect(function() -- line: 608
        -- upvalues: p22 (copy), v77 (copy), v91 (copy), v97 (copy)
        return p22.navigation:register(v91, {
            ref = v77.value,
            onSubmit = v97
        })
    end, { v91, v97 })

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
    local v101 = #t17
    local v102 = p22.isMobile and src.createElement(ButtonComponent, {
        LayoutOrder = 0,
        Text = "‹ Commands",
        TextSize = 16,
        GamepadShouldAutoSelect = true,
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = Theme.interactionPrimary,
        CornerRadius = UDim.new(0, 6),
        OnClick = p22.onBack
    })

    if v102 then
        t17[v101 + 1] = v102
    end

    local v103 = #t17

    t17[v103 + 1] = src.createElement("Frame", {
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
            Text = v96,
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

        local function v104(p30) -- line: 677
            return "/" .. p30
        end

        local v106 = table.create(#aliases)

        for v107, v108 in aliases do
            local _ = v107 - 1

            v106[v107] = "/" .. v108
        end

        t18.Text = "Aliases: " .. table.concat(v106, ", ")
    else
        t18.Text = "Category: " .. p22.command.category
    end

    t18.TextColor3 = Theme.textSecondary
    t18.TextSize = 13
    t18.TextTransparency = 0.2
    t18.TextTruncate = Enum.TextTruncate.AtEnd
    t18.TextXAlignment = Enum.TextXAlignment.Left
    t17[v103 + 2] = src.createElement("TextLabel", t18)

    local v109 = #p22.command.signatures > 1

    if v109 then
        local t19 = {
            order = 2,
            layoutOrder = 3,
            placeholder = "Search command formats",
            navigation = p22.navigation,
            text = formatSignature(p22.command, v78)
        }
        local signatures = p22.command.signatures

        local function v110(_, p32) -- line: 707
            return (tostring(p32))
        end

        local v112 = table.create(#signatures)

        for v113, _ in signatures do
            v112[v113] = tostring(v113 - 1)
        end

        t19.items = v112

        t19.describeItem = function(p33) -- line: 717
            -- upvalues: p22 (copy), formatSignature (copy)
            return {
                displayName = formatSignature(p22.command, p22.command.signatures[tonumber(p33) + 1]),
                aliases = { (formatSignature(p22.command, p22.command.signatures[tonumber(p33) + 1])) }
            }
        end

        t19.onChanged = function(p34) -- line: 723
            -- upvalues: v92 (copy)
            local v115 = tonumber(p34)

            if v115 == nil then
                v115 = 0
            end

            return v92(v115)
        end

        v109 = src.createFragment({
            [p22.command.primaryAlias .. "-" .. tostring(v65)] = src.createElement(CommandMenuDropdown, t19)
        })
    end

    if v109 then
        t17[v103 + 3] = v109
    end

    local v116 = #t17
    local v117

    if v79 then
        local function v118(p35, p36) -- line: 740
            -- upvalues: p22 (copy), v67 (copy), v68 (copy), v72 (copy), v90 (copy), src (copy), ArgumentInput (copy)
            local argument, index = p35.argument, p35.index
            local t20 = {
                navigation = p22.navigation,
                order = v90 + p36,
                argument = argument
            }
            local v119 = v67[index + 1]

            t20.value = if v119 == nil then "" else v119
            t20.layoutOrder = index

            t20.onChanged = function(p37) -- line: 754
                -- upvalues: index (copy), v67 (copy), v68 (copy), v72 (copy)
                local t21 = {}
                local v120 = #t21

                table.move(v67, 1, #v67, v120 + 1, t21)
                t21[index + 1] = p37
                v68(t21)
                v72(nil)
            end

            return src.createElement(ArgumentInput, t20)
        end

        local v122 = table.create(#t15)

        for v123, v124 in t15 do
            v122[v123] = v118(v124, v123 - 1, t15)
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
        local v125 = #t24

        for v126, v127 in v122 do
            t24[v125 + v126] = v127
        end

        v117 = src.createFragment({
            [p22.command.primaryAlias .. "-" .. tostring(v65) .. "-arguments"] = src.createElement(AutoCanvasScrollingFrame, t22, t24)
        })
    else
        v117 = src.createElement("Frame", {
            LayoutOrder = 4,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, p22.isMobile and -340 or -300)
        })
    end

    t17[v116 + 1] = v117

    local v128 = #t17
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
            Text = v95,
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
    local v129 = #t27
    local t28 = {
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 16),
        Font = Enum.Font.Roboto
    }

    if v71 == nil then
        v71 = if v94 ~= nil then v94 else ""
    end

    t28.Text = v71
    t28.TextColor3 = Theme.backgroundError
    t28.TextSize = 13
    t28.TextTruncate = Enum.TextTruncate.AtEnd
    t28.TextXAlignment = Enum.TextXAlignment.Left
    t27[v129 + 1] = src.createElement("TextLabel", t28)
    t27[v129 + 2] = src.createElement(ButtonComponent, {
        [src.Ref] = v77.value,
        Size = UDim2.new(1, 0, 0, 42),
        LayoutOrder = 4,
        BackgroundColor3 = Theme.buttonPrimary,
        CornerRadius = UDim.new(0, 6),
        Disabled = v69 or v94 ~= nil,
        Loading = v69,
        Text = "RUN COMMAND",
        TextSize = 17,
        OnClick = v97
    })
    t17[v128 + 1] = src.createElement("Frame", t26, t27)

    return src.createElement("Frame", t16, t17)
end

local v131 = src2.new(src)(v64)

local function v132(p38, p39) -- line: 887
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), DeviceUtil (copy), ScaleComponent (copy), WidgetComponent (copy), KnitClient (copy), src (copy), UserInputService (copy), Searchbar (copy), ALL_COMMANDS_CATEGORY (copy), COMMAND_MENU_CATEGORY_ORDER (copy), commandMenuEntryComesBefore (copy), Theme (copy), CommandMenuDropdown (copy), CommandMenuNavigation (copy), v4 (copy), v5 (copy), getCommandSearchRank (copy), CommandListButton (copy), v131 (copy)
    local useEffect, useState, v133 = p39.useEffect, p39.useState, p39.useValue
    local ChatController = KnitClient.Controllers.ChatController
    local v134, v135 = useState(p38.Catalog or ChatController:getCommandCatalog())
    local v136, v137 = useState(if p38.Catalog == nil then ChatController:getCommandCatalogLoadState() else "ready")
    local v138, v139 = useState("")
    local v140, v141 = useState(ALL_COMMANDS_CATEGORY)
    local v142 = v134[1]

    if v142 ~= nil then
        v142 = v142.primaryAlias
    end

    local v143, v144 = useState(v142)
    local v145, v146 = useState(false)
    local v147 = DeviceUtil.isSmallScreen()

    if v147 == nil then
        v147 = false
    end

    local v148 = v133(src.createRef())
    local v149 = v133(src.createRef())
    local v150 = v133(src.createRef())
    local v151 = v133(CommandMenuNavigation.new(v148.value))

    useEffect(function() -- line: 911
        -- upvalues: p38 (copy), v151 (copy), UserInputService (copy)
        local connection = UserInputService.InputBegan:Connect(function(p40, p41) -- line: 912
            -- upvalues: v151 (copy)
            return v151.value:handleInput(p40, p41)
        end)

        if p38.FocusSearch then
            v151.value:focus(0)
        end

        return function() -- line: 918
            -- upvalues: connection (copy), v151 (copy)
            connection:Disconnect()
            v151.value:destroy()
        end
    end, {})
    useEffect(function() -- line: 923
        -- upvalues: p38 (copy), ChatController (copy), v135 (copy), v137 (copy)
        if p38.Catalog == nil then
            v135(ChatController:getCommandCatalog())
            v137(ChatController:getCommandCatalogLoadState())

            local connection = ChatController.commandCatalogUpdated:Connect(function(p42) -- line: 931
                -- upvalues: v135 (copy)
                return v135(p42)
            end)
            local connection2 = ChatController.commandCatalogLoadStateUpdated:Connect(v137)

            return function() -- line: 935
                -- upvalues: connection (copy), connection2 (copy)
                connection:Disconnect()
                connection2:Disconnect()
            end
        end

        v135(p38.Catalog)
        v137("ready")

        return nil
    end, { p38.Catalog })
    useEffect(function() -- line: 940
        -- upvalues: KnitClient (copy)
        return function() -- line: 941
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
        end
    end, {})

    v133 = function(p43) -- line: 945
        -- upvalues: v134 (copy), ALL_COMMANDS_CATEGORY (copy)
        local v152 = p43 == ALL_COMMANDS_CATEGORY

        if not v152 then
            v152 = false

            for v153, v154 in v134 do
                local _ = v153 - 1

                if v154.category == p43 then
                    v152 = true
                    break
                end

                v152 = false
            end
        end

        return v152
    end

    local t30 = {}
    local n4 = 0

    for v155, v156 in COMMAND_MENU_CATEGORY_ORDER do
        if v133(v156, v155 - 1, COMMAND_MENU_CATEGORY_ORDER) == true then
            n4 += 1
            t30[n4] = v156
        end
    end

    useEffect(function() -- line: 975
        -- upvalues: v134 (copy), v140 (copy), v141 (copy), ALL_COMMANDS_CATEGORY (copy)
        local v157 = v140 ~= ALL_COMMANDS_CATEGORY

        if v157 then
            local v158 = false

            for v159, v160 in v134 do
                local _ = v159 - 1

                if v160.category == v140 then
                    v158 = true
                    break
                end
            end

            v157 = not v158
        end

        if v157 then
            v141(ALL_COMMANDS_CATEGORY)
        end
    end, { v134, v140 })

    local v161 = string.gsub(string.lower(v138), "^/", "")
    local t31 = {}
    local n5 = 0
    local v162, v163

    for v164, v165 in v134 do
        v162 = v164 - 1
        v163 = v140 == ALL_COMMANDS_CATEGORY or v165.category == v140

        if v163 == true then
            n5 += 1
            t31[n5] = v165
        end
    end

    local v167 = table.create(#t31)

    for v168, v169 in t31 do
        v162 = v168 - 1
        v167[v168] = {
            entry = v169,
            rank = getCommandSearchRank(v169, v161)
        }
    end

    n5 = function(p44) -- line: 1022
        return p44.rank >= 0
    end

    local t32 = {}
    local n6 = 0
    local v170

    for v171, v172 in v167 do
        v170 = v171 - 1

        if v172.rank >= 0 == true then
            n6 += 1
            t32[n6] = v172
        end
    end

    v167 = function(p45, p46) -- line: 1036
        -- upvalues: commandMenuEntryComesBefore (copy)
        if p45.rank == p46.rank then
            return (commandMenuEntryComesBefore(p45.entry, p46.entry))
        end

        return p45.rank < p46.rank
    end

    table.sort(t32, v167)

    v167 = function(p47) -- line: 1040
        return p47.entry
    end

    local v174 = table.create(#t32)

    for v175, v176 in t32 do
        v170 = v175 - 1
        v174[v175] = v176.entry
    end

    local v166 = nil
    local v177

    for v178, v179 in v134 do
        v177 = v178 - 1

        if v179.primaryAlias == v143 == true then
            v166 = v179
            break
        end

        v166 = nil
    end

    if not v166 or table.find(v174, v166) == nil then
        v166 = v174[1]
    end

    local function v180() -- line: 1072
        -- upvalues: v146 (copy), v147 (ref), v151 (copy), v166 (ref)
        if not v166 then
            return nil
        end

        if v147 then
            v146(true)
        end

        v151.value:focus(2)
    end

    useEffect(function() -- line: 1081
        -- upvalues: v144 (copy), v149 (copy), v151 (copy), v174 (copy), v166 (ref), v180 (copy)
        return v151.value:register(0, {
            ref = v149.value,
            onSubmit = v180,
            onMove = function(p48) -- onMove | line: 1085
                -- upvalues: v144 (copy), v174 (copy), v166 (ref)
                local n7 = -1

                for v181, v182 in v174 do
                    local _ = v181 - 1
                    local primaryAlias = v182.primaryAlias
                    local v183 = v166

                    if v183 ~= nil then
                        v183 = v183.primaryAlias
                    end

                    if primaryAlias == v183 == true then
                        n7 = v181 - 1
                        break
                    end
                end

                local v187 = v174[math.clamp(n7 + p48, 0, (math.max(0, #v174 - 1))) + 1]

                if v187 then
                    v144(v187.primaryAlias)
                end
            end
        })
    end, { v174, v166 })
    useEffect(function() -- line: 1111
        -- upvalues: v150 (copy), v174 (copy), v166 (ref)
        local v188 = v150.value:getValue()
        local n8 = -1

        for v189, v190 in v174 do
            local _ = v189 - 1
            local primaryAlias = v190.primaryAlias
            local v191 = v166

            if v191 ~= nil then
                v191 = v191.primaryAlias
            end

            if primaryAlias == v191 == true then
                n8 = v189 - 1
                break
            end
        end

        if not v188 or n8 < 0 then
            return nil
        end

        local v192 = n8 * 64

        if v192 < v188.CanvasPosition.Y then
            v188.CanvasPosition = Vector2.new(0, v192)
        elseif v192 + 58 > v188.CanvasPosition.Y + v188.AbsoluteWindowSize.Y then
            v188.CanvasPosition = Vector2.new(0, v192 + 58 - v188.AbsoluteWindowSize.Y)
        end
    end, { v166, v174 })
    t32 = {
        [src.Ref] = v148.value,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = v4,
        BackgroundTransparency = 1
    }
    v142 = {
        src.createElement(ScaleComponent, {
            MaximumSize = v5,
            ScreenPadding = Theme.widgetScaleComponentScreenPadding
        })
    }
    v133 = #v142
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
    local v193 = #t33

    v163 = not v147 or not v145

    local t34, v194, v195, t35, v196

    if v163 then
        local t36 = {
            BackgroundTransparency = 1,
            SelectionGroup = true,
            Size = if v147 then UDim2.fromScale(1, 1) else UDim2.new(0.38, -6, 1, 0)
        }

        v177 = src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })

        local v197 = src.createElement

        v194 = {
            PlaceHolderText = "Search commands",
            MaxCharLength = 50,
            TextBoxRef = v149.value,
            Size = UDim2.new(1, 0, 0, 38),
            InputText = v138,
            OnTextChange = v139
        }

        local v198 = v147

        function v194.OnFocusLost(_, p50) -- line: 1194
            -- upvalues: v146 (copy), v151 (copy), v166 (ref), v198 (copy)
            if not p50 or not v166 then
                return
            end

            if v198 then
                v146(true)
            end

            v151.value:focus(2)
        end

        v194.BarColor = Theme.interactionPrimary
        v194.CornerRadius = UDim.new(0, 6)
        t34 = {
            v177,
            (v197(Searchbar, v194))
        }
        t34[v140] = src.createElement(CommandMenuDropdown, {
            order = 1,
            height = 38,
            layoutOrder = 2,
            placeholder = "Search categories",
            navigation = v151.value,
            text = v140,
            items = t30,
            onChanged = v141
        })
        v177 = #t34

        v197 = function(p51, p52) -- line: 1215
            -- upvalues: v144 (copy), v146 (copy), v166 (ref), v198 (copy), src (copy), CommandListButton (copy)
            local t37 = {
                command = p51
            }
            local v199 = v166

            if v199 ~= nil then
                v199 = v199.primaryAlias
            end

            t37.selected = v199 == p51.primaryAlias
            t37.layoutOrder = p52
            t37.autoSelect = p52 == 0

            t37.onSelect = function() -- line: 1226
                -- upvalues: p51 (copy), v144 (copy), v146 (copy), v198 (copy)
                v144(p51.primaryAlias)

                if v198 then
                    v146(true)
                end
            end

            return src.createElement(CommandListButton, t37)
        end

        v194 = #v174

        local v200 = table.create(v194)

        for v201, v202 in v174 do
            v200[v201] = v197(v202, v201 - 1, v174)
        end

        v197 = {
            ScrollingFrameRef = v150.value,
            ScrollingFrameProps = {
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, -92)
            }
        }
        v194 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 6)
            }),
            src.createElement("UIPadding", {
                PaddingRight = UDim.new(0, 8)
            })
        }
        v195 = #v194

        for v203, v204 in v200 do
            v194[v195 + v203] = v204
        end

        v195 = #v194
        v200 = #v174 == 0

        if v200 then
            local t38 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 100)
            }

            t35 = {}

            local v205 = src.createElement("UIListLayout", {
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

            if #v134 == 0 then
                if v136 == "failed" then
                    t39.Text = "Unable to load accessible commands."
                elseif v136 == "ready" then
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
                v205,
                createElement("TextLabel", t39)
            }

            for v206, v207 in t41 do
                t40[v206] = v207
            end

            v205 = #t35

            if #v134 == 0 and v136 == "failed" and p38.Catalog == nil then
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
                t35[v205 + 1] = createElement
            end

            v200 = src.createElement("Frame", t38, t35)
        end

        if v200 then
            v194[v195 + 1] = v200
        end

        t34[v177 + 1] = src.createElement(AutoCanvasScrollingFrame, v197, v194)
        v196 = src.createElement("Frame", t36, t34)
    else
        v196 = v163
    end

    t30 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }

    local t42 = {}

    v138 = #t42

    if v196 then
        t42[v138 + 1] = v196
    end

    v138 = #t42

    local v208

    if v166 then
        if not v147 or v145 then
            v208 = src.createElement
            t34 = {
                BackgroundTransparency = 0.65,
                BorderSizePixel = 0
            }

            if v147 then
                t34.Position = UDim2.fromScale(0, 0)
            else
                t34.Position = UDim2.new(0.38, 6, 0, 0)
            end

            if v147 then
                t34.Size = UDim2.fromScale(1, 1)
            else
                t34.Size = UDim2.new(0.62, -6, 1, 0)
            end

            t34.BackgroundColor3 = Theme.backgroundSecondary
            v177 = {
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
            v194 = v166.primaryAlias
            v195 = src.createElement
            t35 = {
                navigation = v151.value,
                command = v166,
                isMobile = v147
            }

            function t35.onBack() -- line: 1340
                -- upvalues: v146 (copy)
                return v146(false)
            end

            t35.onExecute = p38.OnExecute or function(p53, p54) -- line: 1343
                -- upvalues: ChatController (copy)
                return ChatController:executeCommand(p53, p54)
            end
            v177[v194] = v195(v131, t35)
            v208 = v208("Frame", t34, v177)
        else
            v208 = v145
        end
    else
        v208 = v166
    end

    if v208 then
        t42[v138 + 1] = v208
    end

    t33[v193 + 1] = src.createElement("Frame", t30, t42)
    v142[v133 + 1] = src.createElement(WidgetComponent, useEffect, t33)

    return src.createElement("Frame", t32, v142)
end

return {
    CommandMenu = src2.new(src)(v132)
}

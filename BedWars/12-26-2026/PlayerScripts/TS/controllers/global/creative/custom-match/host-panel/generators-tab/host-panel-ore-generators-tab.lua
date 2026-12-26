-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, DropdownComponent, Empty = out.DeviceUtil, out.DropdownComponent, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local HostPanelSetting = RuntimeLib.import(script, script.Parent.Parent, "components", "host-panel-setting").HostPanelSetting
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent, "components", "host-panel-textbox").HostPanelTextBox
local v1 = UDim2.new(1, 0, 0, 50)

local function v2(p1, p2) -- line: 14
    -- upvalues: DeviceUtil (copy), DropdownComponent (copy), Empty (copy), KnitClient (copy), src (copy), ItemType (copy), HostPanelSetting (copy), HostPanelTextBox (copy), v1 (copy)
    local useState = p2.useState
    local v3 = if DeviceUtil.isHoarceKat() then {
        map = {
            Blue = {
                text = "<font color=\"#49B4F2\">Blue</font>",
                value = "1"
            },
            Red = {
                text = "<font color=\"#E32743\">Red</font>",
                value = "2"
            }
        },
        dropDownItems = {
            {
                text = "<font color=\"#49B4F2\">Blue</font>",
                value = "1"
            },
            {
                text = "<font color=\"#E32743\">Red</font>",
                value = "2"
            }
        }
    } else KnitClient.Controllers.TeamController:getTeamDropdown()
    local v4, v5 = useState(p1.store.Game.teams[1].id)

    local function v6(p3, p4) -- line: 42
        -- upvalues: KnitClient (copy)
        local v7 = tonumber(p3)

        if v7 ~= 0 and v7 == v7 and v7 then
            KnitClient.Controllers.CustomMatchController:setGlobalOreGenerators(v7, p4)
        end
    end

    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0, 10)
        })
    }
    local v8 = #t2

    if v3 then
        local t3 = {
            Size = UDim2.fromScale(0.4, 1)
        }

        t3.DefaultItem = v3.map[p1.store.Game.teams[1].name]

        local v9 = v3.map[p1.store.Game.teams[1].name]

        t3.PlaceholderText = if v9 ~= nil then v9.text else v9
        t3.Items = v3.dropDownItems
        t3.OnItemSelected = v5
        t3.LayoutOrder = 1
        v3 = src.createElement(DropdownComponent, t3)
    end

    local t4 = {
        Name = "Team Generator Speed Multiplier",
        Hint = "(multiplier)",
        Size = v1
    }
    local t5 = {}

    t5[#t5 + 1] = v3

    local v10 = #t5
    local t6 = {
        Size = UDim2.fromScale(0.6, 1)
    }
    local v11 = p1.store.CustomMatch.teamGenerators[v4]

    if v11 == nil then
        v11 = 1
    end

    t6.Text = tostring(v11)

    local v12 = p1.store.CustomMatch.teamGenerators[v4]

    if v12 == nil then
        v12 = 1
    end

    t6.PlaceholderText = tostring(v12)
    t6.NumbersOnly = true

    t6.OnFocusLost = function(p5) -- line: 103
        -- upvalues: v4 (copy), KnitClient (copy)
        local v13 = tonumber(p5)

        if v13 ~= 0 and v13 == v13 and v13 then
            KnitClient.Controllers.CustomMatchController:setTeamOreGenerators(v13, v4)
        end
    end

    t6.LayoutOrder = 2
    t5[v10 + 1] = src.createElement(HostPanelTextBox, t6)
    t2[v8 + 1] = src.createElement(HostPanelSetting, t4, t5)
    t2[v8 + 2] = src.createElement(HostPanelSetting, {
        Name = "Emerald Generator Speed Multiplier",
        Hint = "(multiplier)",
        Size = v1
    }, {
        src.createElement(HostPanelTextBox, {
            NumbersOnly = true,
            Text = tostring(p1.store.CustomMatch.globalGenerators.emerald),
            PlaceholderText = tostring(p1.store.CustomMatch.globalGenerators.emerald),
            OnFocusLost = function(p6) -- OnFocusLost | line: 118
                -- upvalues: KnitClient (copy), ItemType (copy)
                local EMERALD = ItemType.EMERALD
                local v15 = tonumber(p6)

                if v15 ~= 0 and v15 == v15 and v15 then
                    KnitClient.Controllers.CustomMatchController:setGlobalOreGenerators(v15, EMERALD)
                end
            end
        })
    })
    t2[v8 + 3] = src.createElement(HostPanelSetting, {
        Name = "Diamond Generator Speed Multiplier",
        Hint = "(multiplier)",
        Size = v1
    }, {
        src.createElement(HostPanelTextBox, {
            NumbersOnly = true,
            Text = tostring(p1.store.CustomMatch.globalGenerators.diamond),
            PlaceholderText = tostring(p1.store.CustomMatch.globalGenerators.diamond),
            OnFocusLost = function(p7) -- OnFocusLost | line: 132
                -- upvalues: KnitClient (copy), ItemType (copy)
                local DIAMOND = ItemType.DIAMOND
                local v17 = tonumber(p7)

                if v17 ~= 0 and v17 == v17 and v17 then
                    KnitClient.Controllers.CustomMatchController:setGlobalOreGenerators(v17, DIAMOND)
                end
            end
        })
    })

    return src.createElement(Empty, t1, t2)
end

return {
    HostPanelOreGeneratorsTab = src2.new(src)(v2)
}

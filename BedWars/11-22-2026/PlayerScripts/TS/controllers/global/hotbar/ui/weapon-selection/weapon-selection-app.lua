-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, Empty = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.Empty
local SlideIn, AudioManager, UILayers = out.SlideIn, out.AudioManager, out.UILayers
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeaponType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weapon-util").WeaponType
local WeaponCard = RuntimeLib.import(script, script.Parent, "weapon-card").WeaponCard

local function v2(p1, p2) -- line: 23
    -- upvalues: Flamework (copy), AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), AudioManager (copy), UILayers (copy), v1 (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), ClientStore (copy), default (copy), GameSound (copy), WeaponType (copy), WeaponCard (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v4 = math.floor(useState(Vector2.new(584, 443)).X * 0.2568493150684932)

    src.createRef()

    local function v5() -- line: 30
        -- upvalues: Flamework (copy), UILayers (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
    end

    local function v6() -- line: 33
        -- upvalues: p1 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), v1 (copy), src (copy), ClientStore (copy), default (copy), GameSound (copy), WeaponType (copy), WeaponCard (copy)
        local v7 = v1.values(WeaponType)

        local function v8(p3, _) -- line: 35
            -- upvalues: p1 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), src (copy), ClientStore (copy), default (copy), GameSound (copy), WeaponCard (copy)
            return src.createElement(WeaponCard, {
                LayoutOrder = 0,
                Selected = false,
                weapon = p3,
                OnClick = function() -- OnClick | line: 40
                    -- upvalues: p3 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
                    if DeviceUtil.isHoarceKat() then
                        ClientStore:dispatch({
                            type = "SetBedwarsWeapon",
                            weapon = p3
                        })

                        return nil
                    end

                    default.Client:Get("BedwarsSetWeapon"):CallServerAsync({
                        weapon = p3
                    }):andThen(function(p5) -- line: 51
                        -- upvalues: p3 (copy), AudioCategory (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
                        if p5 then
                            AudioManager:playAudio(GameSound.ARMOR_UNEQUIP, {
                                category = AudioCategory.UI
                            })
                            ClientStore:dispatch({
                                type = "SetBedwarsWeapon",
                                weapon = p3
                            })
                        end
                    end)
                end,
                store = p1.store
            })
        end

        local t2 = {}
        local n1 = 0

        for v9, v10 in v7 do
            local v11 = v8(v10, v9 - 1, v7)

            if v11 ~= nil then
                n1 += 1
                t2[n1] = v11
            end
        end

        local t3 = {}
        local v12 = #t3

        for v13, v14 in t2 do
            t3[v12 + v13] = v14
        end

        return src.createFragment(t3)
    end

    local t4 = {}
    local t5 = {}

    for v15, v16 in FullScreenMenuBackgroundPresets.GENERIC_BW_IMAGE_PRESET do
        t5[v15] = v16
    end

    t5.OnClick = v5
    t4.Background = t5
    t4.ExitButton = {
        OnClick = v5
    }
    t4.EnableButtonBackgroundPanel = true

    return src.createElement(FullScreenMenu, t4, {
        src.createElement(SlideIn, {}, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(DeviceUtil.isSmallScreen() and 0.15 or 0.025, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 24)
            }),
            Title = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.15)
            }, {
                src.createElement("TextLabel", {
                    Text = "Select Starter Weapon",
                    TextScaled = true,
                    TextXAlignment = "Center",
                    BackgroundTransparency = 1,
                    TextTransparency = 0,
                    LayoutOrder = 2,
                    AnchorPoint = Vector2.new(0, 0),
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            }),
            WeaponList = src.createElement("ScrollingFrame", {
                AutomaticCanvasSize = "Y",
                ScrollingDirection = "Y",
                ScrollBarThickness = 6,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Selectable = false,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 1),
                CanvasSize = UDim2.new(1, 0, 0, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 24)
                }),
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, 3),
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 12)
                }),
                AvailableWeapons = src.createElement(Empty, {
                    AutomaticSize = "Y",
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0)
                }, {
                    src.createElement("UIGridLayout", {
                        HorizontalAlignment = "Left",
                        VerticalAlignment = "Top",
                        SortOrder = "LayoutOrder",
                        FillDirectionMaxCells = 5,
                        CellSize = UDim2.fromOffset(v4, v4 * 1.5),
                        CellPadding = UDim2.fromOffset(20, 20)
                    }),
                    src.createElement(v6)
                })
            })
        })
    })
end

local v19 = src2.new(src)(v2)

return {
    WeaponSelectionApp = src3.connect(function(p6, p7) -- line: 172
        local t11 = {
            store = p6
        }

        for v20, v21 in p7 do
            t11[v20] = v21
        end

        return t11
    end)(v19)
}

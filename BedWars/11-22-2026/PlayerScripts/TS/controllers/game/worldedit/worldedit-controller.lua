-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2, Signal = src.KnitClient, src.KnitClient, src.Signal
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players = services.ContextActionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local RegionHighlight = RuntimeLib.import(script, script.Parent, "region-highlight").RegionHighlight
local WorldToolPositionHUD = RuntimeLib.import(script, script.Parent, "worldedit-position-hud").WorldToolPositionHUD
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "WorldeditController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 48
    -- upvalues: Signal (copy), Maid (copy), HandKnitController (copy), default2 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "WorldeditController"
    p1.maid = Maid.new()
    p1.gamemodeRemotes = default2.Client:GetNamespace("Gamemode")
    p1.regionHighlight = nil
    p1.pos1Highlight = nil
    p1.pos2Highlight = nil
    p1.region = {
        pos1 = nil,
        pos2 = nil
    }
    p1.regionChangeSignal = Signal.new()
    p1.positionTree = nil
    p1.mobilePositionSelection = 1
end

function self.KnitStart(p2) -- line: 64
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
    p2.regionChangeSignal:Connect(function(p3) -- line: 66
        -- upvalues: p2 (copy)
        p2:onRegionChange(p3)
    end)
    p2.gamemodeRemotes:Get("RegionUpdate"):Connect(function(p4) -- line: 70
        -- upvalues: p2 (copy)
        local region = p4.region

        p2.region = {
            pos1 = region.pos1,
            pos2 = region.pos2
        }
        p2.regionChangeSignal:Fire({
            pos1 = region.pos1,
            pos2 = region.pos2
        })
    end)
end

function self.isRelevantItem(_, p6) -- line: 82
    -- upvalues: ItemType (copy)
    return p6.itemType == ItemType.WORLD_EDIT_WAND
end

function self.onEnable(p7, _) -- line: 85
    -- upvalues: Flamework (copy), BlockEngine (copy), BlockSelectorMode (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), KnitClient2 (copy), v1 (copy), src2 (copy), ContextActionService (copy), Players (copy), ClientSyncEvents (copy), ClientBlockEngine (copy), AbilityId (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy), Theme (copy), images (copy)
    if not KnitClient2.Controllers.GamemodeController:isLocalPlayerInCreativeMode() then
        return nil
    end

    local regionHighlight = p7.regionHighlight

    if regionHighlight ~= nil then
        regionHighlight:enable()
    end

    local pos1Highlight = p7.pos1Highlight

    if pos1Highlight ~= nil then
        pos1Highlight:enable()
    end

    local pos2Highlight = p7.pos2Highlight

    if pos2Highlight ~= nil then
        pos2Highlight:enable()
    end

    p7:displaySetPositions(p7.region.pos1, p7.region.pos2)

    if DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls() then
        ContextActionService:BindAction("worldedit-wand-mobile-select", function(_, p10, _) -- line: 104
            -- upvalues: p7 (copy), BlockEngine (copy), BlockSelectorMode (copy), ClientBlockEngine (copy)
            if p10 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            local v4 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT)

            if if v4 == nil then v4 else v4.target then
                local target = v4.target

                if not BlockEngine:getStore():getBlockAt(target.blockRef.blockPosition) then
                    return nil
                end

                if p7.mobilePositionSelection == 1 then
                    p7.gamemodeRemotes:Get("SetPosition1"):CallServer(target.blockRef.blockPosition)
                    p7.mobilePositionSelection = 2
                elseif p7.mobilePositionSelection == 2 then
                    p7.gamemodeRemotes:Get("SetPosition2"):CallServer(target.blockRef.blockPosition)
                    p7.mobilePositionSelection = 1
                end

                p7.region.pos1 = BlockEngine:getWorldPosition(target.blockRef.blockPosition)
                p7.regionChangeSignal:Fire(p7.region)
            end

            return Enum.ContextActionResult.Pass
        end, false, Enum.UserInputType.Touch)
        p7.maid:GiveTask(function() -- line: 130
            -- upvalues: ContextActionService (copy)
            ContextActionService:UnbindAction("worldedit-wand-mobile-select")
        end)
    else
        ContextActionService:BindAction("worldedit-wand-left-click", function(_, p13, _) -- line: 135
            -- upvalues: p7 (copy), BlockEngine (copy), BlockSelectorMode (copy), ClientBlockEngine (copy)
            if p13 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            local v5 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT)

            if if v5 == nil then v5 else v5.target then
                local target = v5.target

                if not BlockEngine:getStore():getBlockAt(target.blockRef.blockPosition) then
                    return nil
                end

                p7.gamemodeRemotes:Get("SetPosition1"):CallServer(target.blockRef.blockPosition)
                p7.region.pos1 = BlockEngine:getWorldPosition(target.blockRef.blockPosition)
                p7.regionChangeSignal:Fire(p7.region)
            end

            return Enum.ContextActionResult.Pass
        end, false, Enum.UserInputType.MouseButton1, Enum.KeyCode.ButtonR2)
        ContextActionService:BindAction("worldedit-wand-right-click", function(_, p16, _) -- line: 156
            -- upvalues: p7 (copy), BlockEngine (copy), BlockSelectorMode (copy), ClientBlockEngine (copy)
            if p16 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            local v6 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT)

            if if v6 == nil then v6 else v6.target then
                local target = v6.target

                if not BlockEngine:getStore():getBlockAt(target.blockRef.blockPosition) then
                    return nil
                end

                p7.gamemodeRemotes:Get("SetPosition2"):CallServer(target.blockRef.blockPosition)
                p7.region.pos2 = BlockEngine:getWorldPosition(target.blockRef.blockPosition)
                p7.regionChangeSignal:Fire(p7.region)
            end

            return Enum.ContextActionResult.Pass
        end, false, Enum.UserInputType.MouseButton2)
        p7.maid:GiveTask(function() -- line: 176
            -- upvalues: ContextActionService (copy)
            ContextActionService:UnbindAction("worldedit-wand-right-click")
            ContextActionService:UnbindAction("worldedit-wand-left-click")
        end)
    end

    p7:setupYield(function() -- line: 181
        -- upvalues: Flamework (copy), AbilityId (copy), images (copy)
        local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.WORLD_EDIT_RADIAL_WHEEL, {
            abilityType = "ItemSecondary",
            abilityButton = {
                icon = images.kits.blood_assassin.abilities.blood_assassin_ability_icon
            }
        }):expect()

        return function() -- line: 188
            -- upvalues: v7 (copy)
            v7.Destroy()
        end
    end)
    p7.maid:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p18) -- line: 192
        -- upvalues: p7 (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), KnitClient2 (copy), v1 (copy), src2 (copy), Players (copy), AbilityId (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy), Theme (copy)
        if p18.ability ~= AbilityId.WORLD_EDIT_RADIAL_WHEEL or p18:isCancelled() or p18.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        local t4 = {}
        local t5 = {
            title = "Set",
            description = "Sets region to a selected block.",
            element = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.WORLD_EDIT_SET,
                Size = UDim2.fromScale(1, 1)
            }),
            onSelect = function() -- onSelect | line: 211
                -- upvalues: p7 (copy), KnitClient2 (copy), v1 (copy), getItemMeta (copy), ItemType (copy)
                local v8 = v1.values(ItemType)

                local function v9(p19) -- line: 213
                    -- upvalues: getItemMeta (copy)
                    return getItemMeta(p19).block ~= nil
                end

                local t6 = {}
                local n1 = 0

                for v10, v11 in v8 do
                    local _ = v10 - 1

                    if getItemMeta(v11).block ~= nil == true then
                        n1 += 1
                        t6[n1] = v11
                    end
                end

                KnitClient2.Controllers.AutoCompleteDropdownController:openAutoCompleteDropdownMenu(t6, function(p20) -- line: 227
                    -- upvalues: getItemMeta (copy)
                    local v12 = getItemMeta(p20)

                    return {
                        actionDescription = "select",
                        displayName = v12.displayName,
                        aliases = { v12.displayName },
                        image = v12.image
                    }
                end, function(p21) -- line: 235
                    -- upvalues: p7 (copy)
                    if p21 == "" or not p21 then
                        return nil
                    end

                    p7.gamemodeRemotes:Get("SetOperation"):SendToServer(p21)
                end)
                KnitClient2.Controllers.RadialWheelController:closeRadialWheel()
            end
        }
        local t7 = {
            title = "Replace",
            description = "Replaces selected blocks in a region with a different block.",
            element = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.WORLD_EDIT_REPLACE,
                Size = UDim2.fromScale(1, 1)
            }),
            onSelect = function() -- onSelect | line: 252
                -- upvalues: p7 (copy), ColorUtil (copy), Empty (copy), KnitClient2 (copy), v1 (copy), src2 (copy), getItemMeta (copy), ItemType (copy), Theme (copy)
                local v13 = v1.values(ItemType)

                local function v14(p22) -- line: 254
                    -- upvalues: getItemMeta (copy)
                    return getItemMeta(p22).block ~= nil
                end

                local t8 = {}
                local n2 = 0

                for v15, v16 in v13 do
                    local _ = v15 - 1

                    if getItemMeta(v16).block ~= nil == true then
                        n2 += 1
                        t8[n2] = v16
                    end
                end

                local v17, v18

                KnitClient2.Controllers.AutoCompleteDropdownController:openAutoCompleteDropdownMenu(t8, function(p23) -- line: 270
                    -- upvalues: getItemMeta (copy)
                    local v20 = getItemMeta(p23)

                    return {
                        actionDescription = "select",
                        displayName = v20.displayName,
                        aliases = { v20.displayName },
                        image = v20.image
                    }
                end, function(p24) -- line: 278
                    -- upvalues: t8 (copy), v17 (ref), v18 (ref), p7 (copy), ColorUtil (copy), Empty (copy), KnitClient2 (copy), src2 (copy), getItemMeta (copy), Theme (copy)
                    v17 = p24

                    if not v17 then
                        return nil
                    end

                    KnitClient2.Controllers.AutoCompleteDropdownController:openAutoCompleteDropdownMenu(t8, function(p25) -- line: 284
                        -- upvalues: getItemMeta (copy)
                        local v21 = getItemMeta(p25)

                        return {
                            actionDescription = "select",
                            displayName = v21.displayName,
                            aliases = { v21.displayName },
                            image = v21.image
                        }
                    end, function(p26) -- line: 292
                        -- upvalues: v17 (ref), v18 (ref), p7 (copy)
                        v18 = p26

                        if not v18 then
                            return nil
                        end

                        p7.gamemodeRemotes:Get("ReplaceOperation"):SendToServer(v17, v18)
                    end, {
                        additionalElements = src2.createFragment({
                            ReplaceHUD = src2.createElement("Frame", {
                                BackgroundTransparency = 0.5,
                                BorderSizePixel = 0,
                                Size = UDim2.new(0.3363119415109667, 0, 0, 20),
                                Position = UDim2.new(0.5, 0, 0.25, -20),
                                AnchorPoint = Vector2.new(0.5, 0),
                                BackgroundColor3 = Theme.backgroundPrimary
                            }, {
                                src2.createElement(Empty, {
                                    Size = UDim2.fromScale(1, 1)
                                }, {
                                    src2.createElement("UIListLayout", {
                                        FillDirection = Enum.FillDirection.Horizontal,
                                        VerticalAlignment = Enum.VerticalAlignment.Center,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Left
                                    }),
                                    src2.createElement("TextLabel", {
                                        Text = " Replacing",
                                        TextScaled = true,
                                        BackgroundTransparency = 1,
                                        TextColor3 = ColorUtil.WHITE,
                                        Font = Enum.Font.Roboto,
                                        Size = UDim2.new(0, 80, 1, 0),
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        TextYAlignment = Enum.TextYAlignment.Bottom
                                    }),
                                    src2.createElement("ImageLabel", {
                                        BackgroundTransparency = 1,
                                        Image = getItemMeta(v17).image,
                                        Size = UDim2.fromScale(0.74, 1)
                                    }, {
                                        src2.createElement("UIAspectRatioConstraint", {
                                            AspectRatio = 1
                                        })
                                    })
                                })
                            })
                        })
                    })
                end)
                KnitClient2.Controllers.RadialWheelController:closeRadialWheel()
            end
        }
        local t9 = {
            title = "Copy",
            description = "Copies the selected region.",
            element = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.WORLD_EDIT_COPY,
                Size = UDim2.fromScale(1, 1)
            }),
            onSelect = function() -- onSelect | line: 351
                -- upvalues: p7 (copy), KnitClient2 (copy)
                p7.gamemodeRemotes:Get("CopyOperation"):SendToServer()
                KnitClient2.Controllers.RadialWheelController:closeRadialWheel()
            end
        }
        local t10 = {
            title = "Paste",
            description = "Pastes the selected region.",
            element = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.WORLD_EDIT_PASTE,
                Size = UDim2.fromScale(1, 1)
            }),
            onSelect = function() -- onSelect | line: 364
                -- upvalues: p7 (copy), KnitClient2 (copy)
                p7.gamemodeRemotes:Get("PasteOperation"):SendToServer()
                KnitClient2.Controllers.RadialWheelController:closeRadialWheel()
            end
        }
        local t11 = {
            title = "Rotate",
            description = "Rotates the selected region.",
            element = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.WORLD_EDIT_ROTATE,
                Size = UDim2.fromScale(1, 1)
            }),
            onSelect = function() -- onSelect | line: 377
                -- upvalues: p7 (copy), KnitClient2 (copy)
                p7.gamemodeRemotes:Get("RotateOperation"):SendToServer(0, nil, nil)
                KnitClient2.Controllers.RadialWheelController:closeRadialWheel()
            end
        }
        local t12 = {
            title = "Undo",
            description = "Reverts the last action.",
            element = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.WORLD_EDIT_UNDO,
                Size = UDim2.fromScale(1, 1)
            }),
            onSelect = function() -- onSelect | line: 394
                -- upvalues: p7 (copy), KnitClient2 (copy)
                p7.gamemodeRemotes:Get("UndoOperation"):SendToServer()
                KnitClient2.Controllers.RadialWheelController:closeRadialWheel()
            end
        }
        local t13 = {
            title = "Redo",
            description = "Restores the last reverted action.",
            element = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.WORLD_EDIT_REDO,
                Size = UDim2.fromScale(1, 1)
            }),
            onSelect = function() -- onSelect | line: 407
                -- upvalues: p7 (copy), KnitClient2 (copy)
                p7.gamemodeRemotes:Get("RedoOperation"):SendToServer()
                KnitClient2.Controllers.RadialWheelController:closeRadialWheel()
            end
        }
        local t14 = {
            title = "Delete",
            description = "Deletes all blocks in the selected region.",
            element = src2.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.WORLD_EDIT_DELETE,
                Size = UDim2.fromScale(1, 1)
            }),
            onSelect = function() -- onSelect | line: 420
                -- upvalues: p7 (copy), KnitClient2 (copy)
                p7.gamemodeRemotes:Get("DeleteOperation"):SendToServer()
                KnitClient2.Controllers.RadialWheelController:closeRadialWheel()
            end
        }

        table.insert(t4, t7)
        table.insert(t4, t12)
        table.insert(t4, t13)
        table.insert(t4, t14)
        table.insert(t4, t11)
        table.insert(t4, t10)
        table.insert(t4, t9)
        table.insert(t4, t5)

        local inputObject = p18.inputObject
        local v24 = DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls()

        if not v24 then
            v24 = (if inputObject == nil then inputObject else inputObject.UserInputType) == Enum.UserInputType.MouseButton1
        end

        local inputObject2 = if v24 then nil else inputObject

        if (if inputObject == nil then inputObject else inputObject.UserInputType) == Enum.UserInputType.MouseButton1 then
        end

        local RadialWheelController = KnitClient.Controllers.RadialWheelController
        local v25, v26

        if inputObject2 then
            local _UDim2 = UDim2
            local v27 = if inputObject == nil then inputObject else inputObject.Position.X

            if inputObject ~= nil then
                inputObject = inputObject.Position.Y
            end

            v25 = _UDim2.fromOffset(v27, inputObject)
        else
            v25 = UDim2.fromScale(0.5, 0.5)
            v26 = UDim2.fromScale(0.6, 0.6)
        end

        RadialWheelController:openRadialWheel(t4, 8, inputObject2, true, v25, v26)
    end))
    p7.maid:GiveTask(function() -- line: 469
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("worldedit-wand-left-click")
        ContextActionService:UnbindAction("worldedit-wand-right-click")
    end)
end

function self.onDisable(p27) -- line: 474
    p27.maid:DoCleaning()

    local regionHighlight = p27.regionHighlight

    if regionHighlight ~= nil then
        regionHighlight:disable()
    end

    local pos1Highlight = p27.pos1Highlight

    if pos1Highlight ~= nil then
        pos1Highlight:disable()
    end

    local pos2Highlight = p27.pos2Highlight

    if pos2Highlight ~= nil then
        pos2Highlight:disable()
    end
end

function self.displaySetPositions(p28, p29, p30) -- line: 489
    -- upvalues: default (copy), src2 (copy), Players (copy), WorldToolPositionHUD (copy)
    local v28 = if p29 and p30 then Vector3.new(math.abs(p29.X - p30.X), math.abs(p29.Y - p30.Y), (math.abs(p29.Z - p30.Z))) else nil

    if p28.positionTree then
        src2.update(p28.positionTree, src2.createElement(WorldToolPositionHUD, {
            Label = "World Edit Positions",
            Pos1Color = Color3.fromRGB(254, 185, 76),
            Pos2Color = Color3.fromRGB(72, 219, 66),
            SizeColor = Color3.fromRGB(255, 46, 242),
            Pos1 = p29,
            Pos2 = p30,
            Size = v28
        }))
    else
        local v35 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v35 then
            default.Warn("WorldEditController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return nil
        end

        p28.positionTree = src2.mount(src2.createElement(WorldToolPositionHUD, {
            Label = "World Edit Positions",
            Pos1Color = Color3.fromRGB(254, 185, 76),
            Pos2Color = Color3.fromRGB(72, 219, 66),
            SizeColor = Color3.fromRGB(255, 46, 242),
            Pos1 = p29,
            Pos2 = p30,
            Size = v28
        }), v35)
        p28.maid:GiveTask(function() -- line: 519
            -- upvalues: p28 (copy), src2 (copy)
            if p28.positionTree then
                src2.unmount(p28.positionTree)
                p28.positionTree = nil
            end
        end)
    end
end

function self.onRegionChange(p31, p32) -- line: 527
    -- upvalues: BLOCK_SIZE (copy), RegionHighlight (copy)
    local pos1, pos2 = p32.pos1, p32.pos2

    p31:displaySetPositions(pos1, pos2)

    if pos1 then
        if p31.pos1Highlight then
            p31.pos1Highlight:updateRegion(pos1, pos1)
        else
            p31.pos1Highlight = RegionHighlight.new(pos1, pos1, {
                selectionBox = {
                    Transparency = 0,
                    LineThickness = 0.06,
                    Color3 = Color3.fromRGB(255, 204, 89),
                    SurfaceColor3 = Color3.fromRGB(196, 143, 59)
                },
                extraSizeIncrement = BLOCK_SIZE + 0.01
            })
        end
    end

    if pos2 then
        if p31.pos2Highlight then
            p31.pos2Highlight:updateRegion(pos2, pos2)
        else
            p31.pos2Highlight = RegionHighlight.new(pos2, pos2, {
                selectionBox = {
                    Transparency = 0,
                    LineThickness = 0.06,
                    Color3 = Color3.fromRGB(115, 255, 115),
                    SurfaceColor3 = Color3.fromRGB(64, 196, 59)
                },
                extraSizeIncrement = BLOCK_SIZE + 0.01
            })
        end
    end

    if pos1 and pos2 then
        if p31.regionHighlight then
            p31.regionHighlight:updateRegion(pos1, pos2)
        else
            p31.regionHighlight = RegionHighlight.new(pos1, pos2, {
                extraSizeIncrement = BLOCK_SIZE
            })
        end
    end
end

KnitClient.CreateController(self.new())

return nil

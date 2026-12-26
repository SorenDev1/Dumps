-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "misc", "kit-viewport").KitViewport

local function v1(p1, p2) -- line: 19
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy), BedwarsImageId (copy), PlaceUtil (copy), KitViewport (copy)
    local _ = p2.useState

    src.createRef()

    local v2, v3

    if p1.SelectedKitSkin == p1.Skin then
        v2 = true
        v3 = true
    else
        v2 = false
        v3 = false
    end

    local SelectedKitSkin = p1.SelectedKitSkin

    if SelectedKitSkin then
        local variantOfSkin = BedwarsKitSkinMeta[p1.SelectedKitSkin].variantOfSkin

        if variantOfSkin ~= nil then
            variantOfSkin = variantOfSkin.parentSkin
        end

        SelectedKitSkin = variantOfSkin == p1.Skin
    end

    if SelectedKitSkin then
        v2 = true
        v3 = true
    end

    local v4 = p1.Skin == BedwarsKitSkin.DEFAULT
    local v5 = false

    if p1.Skin then
        if v4 then
            v5 = v4
        elseif DeviceUtil.isHoarceKat() then
            local ownedKitSkins = p1.store.Bedwars.ownedKitSkins
            local Skin = p1.Skin

            v5 = table.find(ownedKitSkins, Skin) ~= nil
        else
            v5 = KnitClient.Controllers.UnlockController:isKitSkinUnlocked(p1.Skin)
        end
    end

    local v6 = false

    if p1.store.Bedwars.equippedKitSkins then
        v6 = p1.Skin == p1.store.Bedwars.equippedKitSkins[p1.Kit]
    end

    local t1 = {}

    for v7, v8 in p1 do
        t1[v7] = v8
    end

    t1.Kit = nil
    t1.Skin = nil
    t1.SelectedKitSkin = nil
    t1.SetSelectedKitSkin = nil
    t1.store = nil
    t1.Size = nil

    local t2 = {
        Size = if not p1.Size then nil elseif v3 then p1.Size + UDim2.fromOffset(p1.Size.X.Offset * 0.05, p1.Size.Y.Offset * 0.05) else p1.Size
    }

    for v9, v10 in t1 do
        t2[v9] = v10
    end

    local t3 = {
        src.createElement("UIPadding", {
            PaddingBottom = UDim.new(0, 1),
            PaddingLeft = UDim.new(0, 1),
            PaddingRight = UDim.new(0, 1),
            PaddingTop = UDim.new(0, 1)
        }),
        KitSkinPreviewButton = src.createElement("ImageButton", {
            Size = UDim2.fromScale(0.05, 0.05),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(0.95, 0.05),
            Image = BedwarsImageId.EYE_SOLID,
            BackgroundTransparency = 1,
            ImageTransparency = 0.2,
            ScaleType = Enum.ScaleType.Fit,
            [src.Event.MouseEnter] = function(p3) -- line: 101
                p3.ImageTransparency = 0
            end,
            [src.Event.MouseLeave] = function(p4) -- line: 104
                p4.ImageTransparency = 0.2
            end,
            [src.Event.Activated] = function() -- line: 107
                -- upvalues: p1 (copy), v2 (ref), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy), BedwarsKitSkin (copy)
                KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
                    kit = p1.Kit,
                    kitSkin = if p1.Skin == BedwarsKitSkin.DEFAULT then BedwarsKitSkin.DEFAULT elseif v2 then p1.SelectedKitSkin else p1.Skin
                }, {
                    onOpen = function() -- onOpen | line: 112
                        -- upvalues: KnitClient (copy)
                        KnitClient.Controllers.LobbyHudController:unmountLobbyHud()
                        KnitClient.Controllers.HotbarController:unmountHotbar()
                    end,
                    onClose = function() -- onClose | line: 116
                        -- upvalues: p1 (copy), v2 (ref), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                            SelectedKit = p1.Kit,
                            SelectedKitSkin = if v2 then p1.SelectedKitSkin else p1.Skin
                        })
                        KnitClient.Controllers.LockerPreviewController:closePreview()
                    end
                })
            end,
            Visible = p1.Kit ~= BedwarsKit.NONE and PlaceUtil.isLobbyServer()
        }, {
            src.createElement("UISizeConstraint", {
                MinSize = Vector2.new(10, 10),
                MaxSize = Vector2.new(50, 50)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local v12 = #t3
    local t7 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = ColorUtil.brighten(ColorUtil.BLACK, v2 and 0.2 or 0),
        BackgroundTransparency = v2 and 0.4 or 0.5,
        BorderSizePixel = 0,
        Selectable = true,
        [src.Event.Activated] = function() -- line: 145
            -- upvalues: p1 (copy), v5 (ref), v6 (ref), DeviceUtil (copy), KnitClient (copy), ClientStore (copy)
            p1.SetSelectedKitSkin(p1.Skin)

            if v5 and not v6 then
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "EquipKitSkin",
                        kit = p1.Kit,
                        kitSkin = p1.Skin
                    })
                else
                    KnitClient.Controllers.KitSkinController:equipKitSkin(p1.Kit, p1.Skin)
                end
            end
        end
    }
    local t9 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Transparency = 0.5,
            Color = if v2 then Color3.fromRGB(204, 194, 61) else ColorUtil.WHITE
        })
    }
    local v14 = #t9
    local t10 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ScaleType = Enum.ScaleType.Crop,
        ImageRectSize = if not v4 or p1.Kit ~= BedwarsKit.AERY then nil else Vector2.new(350, 400),
        Kit = p1.Kit,
        Skin = if v4 then nil elseif v2 then p1.SelectedKitSkin else p1.Skin
    }
    local t11 = {}
    local v15 = #t11
    local v16 = not v5 and src.createFragment({
        Icon_Locked = src.createElement("Frame", {
            BackgroundTransparency = 0.5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            Icon_Locked = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.15, 0.15),
                Image = BedwarsImageId.LOCK_SOLID,
                ScaleType = Enum.ScaleType.Fit
            })
        })
    })

    if v16 then
        t11[v15 + 1] = v16
    end

    t9[v14 + 1] = src.createElement(KitViewport, t10, t11)
    t3[v12 + 1] = src.createElement("ImageButton", t7, t9)

    return src.createElement(Empty, t2, t3)
end

return {
    KitDetailsKitSkinCard = src2.new(src)(v1)
}

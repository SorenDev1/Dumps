-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "misc", "kit-viewport").KitViewport

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), TweenService (copy), ClientStore (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), BedwarsImageId (copy), Theme (copy), KitViewport (copy)
    local _ = p2.useState
    local v2 = src.createRef()
    local v3 = p1.SelectedSkin == p1.Skin
    local SelectedSkin = p1.SelectedSkin

    if SelectedSkin then
        local variantOfSkin = BedwarsKitSkinMeta[p1.SelectedSkin].variantOfSkin

        if variantOfSkin ~= nil then
            variantOfSkin = variantOfSkin.parentSkin
        end

        SelectedSkin = variantOfSkin == p1.Skin
    end

    if SelectedSkin then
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

    local t1 = {
        Size = UDim2.fromScale(0.25, 0.88),
        BackgroundTransparency = 1,
        [src.Event.Activated] = function() -- line: 57
            -- upvalues: p1 (copy), v5 (ref), v6 (ref), DeviceUtil (copy), KnitClient (copy), ClientStore (copy)
            p1.SetSelectedSkin(p1.Skin)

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
        end,
        [src.Event.MouseEnter] = function() -- line: 71
            -- upvalues: v2 (copy), TweenService (copy)
            TweenService:Create(v2:getValue(), TweenInfo.new(0.15), {
                BackgroundTransparency = 1
            }):Play()
        end,
        [src.Event.MouseLeave] = function() -- line: 78
            -- upvalues: v2 (copy), v3 (ref), TweenService (copy)
            if v3 then
                return nil
            end

            TweenService:Create(v2:getValue(), TweenInfo.new(0.15), {
                BackgroundTransparency = 0.8
            }):Play()
        end
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.03, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 1.5,
            Color = if v3 then ColorUtil.WHITE else Theme.textPrimary,
            Transparency = (v6 or v3) and 0 or 0.7
        }),
        Dark_Overlay = src.createElement("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK,
            BackgroundTransparency = v3 and 1 or 0.8,
            BorderSizePixel = 0,
            [src.Ref] = v2,
            ZIndex = 3
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.03, 0)
            })
        })
    }
    local v13 = #t2
    local t5 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.93, 0.93)
    }
    local t6 = {}
    local v14 = #t6
    local v15 = not v5 and src.createFragment({
        Icon_Locked = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(0.95, 0.05),
            Size = UDim2.fromScale(0.15, 0.15),
            Image = BedwarsImageId.LOCK_SOLID
        })
    })

    if v15 then
        t6[v14 + 1] = v15
    end

    local v16 = #t6 + 1

    if v4 then
        t6[v16] = src.createElement(KitViewport, {
            Kit = p1.Kit
        })
    else
        t6[v16] = src.createElement(KitViewport, {
            Kit = p1.Kit,
            Skin = p1.Skin
        })
    end

    t2[v13 + 1] = src.createElement(Empty, t5, t6)

    return src.createElement("ImageButton", t1, t2)
end

return {
    KitSkinCard = src2.new(src)(v1)
}

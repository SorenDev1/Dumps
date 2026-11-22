-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Empty, Padding = out.AutoCanvasScrollingFrame, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class").BedwarsClass
local getBedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").getBedwarsClassMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BedBreakEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-meta").BedBreakEffectMeta
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local KillEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-meta").KillEffectMeta
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local WinEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-meta").WinEffectMeta
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local SectionTitle = RuntimeLib.import(script, script.Parent.Parent.Parent, "stats-board", "ui", "section-title").SectionTitle
local EquippedRow = RuntimeLib.import(script, script.Parent, "equipped-row").EquippedRow

local function v1(p1, p2) -- line: 22
    -- upvalues: AutoCanvasScrollingFrame (copy), Empty (copy), Padding (copy), src (copy), getItemSkinMeta (copy), getBedwarsKitMeta (copy), BedwarsClass (copy), getBedwarsClassMeta (copy), BedwarsImageId (copy), BedBreakEffectMeta (copy), BedBreakEffectType (copy), KillEffectMeta (copy), KillEffectType (copy), WinEffectMeta (copy), WinEffectType (copy), SectionTitle (copy), EquippedRow (copy)
    local _ = p2.useState
    local equipped = p1.ProfileData.equipped
    local v2 = getBedwarsKitMeta(equipped.activeKit)
    local kitClass = v2.kitClass

    if kitClass == nil then
        kitClass = BedwarsClass.MISC
    end

    local v3 = getBedwarsClassMeta(kitClass)
    local imageId = getBedwarsClassMeta(BedwarsClass.FIGHTER).imageId
    local v4 = KillEffectMeta[equipped.selectedKillEffect]
    local v5 = BedBreakEffectMeta[equipped.selectedBedBreakEffect]
    local v6 = WinEffectMeta[equipped.selectedWinEffect]
    local v7 = if equipped.bedSkin then getItemSkinMeta(equipped.bedSkin) else nil
    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 1),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(Padding, {
            Padding = {
                Right = 10,
                Left = 10,
                Top = 10,
                Bottom = 0
            }
        }),
        src.createElement(SectionTitle, {
            title = "Equipped",
            SectionDivider = true
        })
    }
    local v8 = #t2
    local t3 = {
        ScrollingFrameProps = {
            Size = UDim2.fromScale(1, 0.9)
        }
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local _ = #t4
    local t5 = {
        LayoutOrder = 3
    }

    t5.Image = if v2 == nil then v2 else v2.renderImage
    t5.Icon = if kitClass ~= BedwarsClass.MISC then v3.imageId else imageId
    t5.Type = "Kit"
    t5.Name = if v2 ~= nil then v2.name else v2
    t5.None = false
    t4.KitRow = src.createElement(EquippedRow, t5)

    local t6 = {
        LayoutOrder = 0
    }
    local v9 = if v4 == nil then v4 else v4.image

    t6.Image = if v9 == nil then "" else v9
    t6.Icon = BedwarsImageId.HUD_KILLS_ICON
    t6.Type = "Kill Effect"
    t6.Name = if v4 ~= nil then v4.name else v4
    t6.None = equipped.selectedKillEffect == KillEffectType.NONE
    t4.KillEffectRow = src.createElement(EquippedRow, t6)

    local t7 = {
        LayoutOrder = 2
    }
    local v10 = if v5 == nil then v5 else v5.image

    t7.Image = if v10 == nil then "" else v10
    t7.Icon = BedwarsImageId.HUD_BEDS_ICON
    t7.Type = "Bed Break Effect"
    t7.Name = if v5 ~= nil then v5.name else v5
    t7.None = equipped.selectedBedBreakEffect == BedBreakEffectType.NONE
    t4.BedBreakEffectRow = src.createElement(EquippedRow, t7)

    local t8 = {
        LayoutOrder = 3
    }
    local v11 = if v6 == nil then v6 else v6.image

    t8.Image = if v11 == nil then "" else v11
    t8.Icon = BedwarsImageId.TROPHY_SOLID
    t8.Type = "Win Effect"
    t8.Name = if v6 ~= nil then v6.name else v6
    t8.None = equipped.selectedWinEffect == WinEffectType.NONE
    t4.WinEffectRow = src.createElement(EquippedRow, t8)

    local t9 = {
        LayoutOrder = 4
    }
    local v12 = if v7 == nil then v7 else v7.renderImage

    t9.Image = if v12 == nil then "" else v12
    t9.Icon = BedwarsImageId.HUD_BEDS_ICON
    t9.Type = "Bed Skin"

    local v13 = if v7 == nil then v7 else v7.name

    t9.Name = if v13 == nil then "" else v13
    t9.None = v7 == nil
    t4.BedSkinRow = src.createElement(EquippedRow, t9)
    t2[v8 + 1] = src.createElement(AutoCanvasScrollingFrame, t3, t4)

    return src.createElement(Empty, t1, t2)
end

return {
    CurrentlyEquipped = src2.new(src)(v1)
}

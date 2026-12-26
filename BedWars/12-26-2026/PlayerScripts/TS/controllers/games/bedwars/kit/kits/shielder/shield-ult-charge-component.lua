-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local InfernalShieldBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "infernal-shield-balance").InfernalShieldBalance
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), ProgressBar (copy), KnitClient (copy), Maid (copy), src (copy), InfernalShieldBalance (copy), BedwarsKitSkinMeta (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local Character = p1.player.Character
    local v4 = ColorUtil.hexColor(12060447)

    if Character then
        local shielder = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)].shielder

        if shielder ~= nil then
            shielder = shielder.effectColor
        end

        v4 = shielder or v4
    end

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), v3 (copy), Maid (copy)
        local v6 = Maid.new()
        local InfernalShieldUltCharge = p1.player:GetAttribute("InfernalShieldUltCharge")

        if InfernalShieldUltCharge == nil then
            InfernalShieldUltCharge = 0
        end

        v3(InfernalShieldUltCharge)
        v6:GiveTask(p1.player:GetAttributeChangedSignal("InfernalShieldUltCharge"):Connect(function() -- line: 38
            -- upvalues: p1 (copy), v3 (copy)
            local InfernalShieldUltCharge = p1.player:GetAttribute("InfernalShieldUltCharge")

            if InfernalShieldUltCharge == nil then
                InfernalShieldUltCharge = 0
            end

            v3(InfernalShieldUltCharge)
        end))

        return function() -- line: 45
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, {})

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
        Progress = v2 / InfernalShieldBalance.SHIELD_ULT_CHARGE_REQ,
        BarGradient = ColorSequence.new(v4, v4),
        Title = {
            text = "Leap Charge"
        }
    })
end

return {
    ShieldUltChargeComponent = src2.new(src)(v1)
}

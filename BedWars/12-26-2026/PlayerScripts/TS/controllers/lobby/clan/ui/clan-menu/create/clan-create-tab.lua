-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local ClanCreateForm = RuntimeLib.import(script, script.Parent, "clan-create-form").ClanCreateForm
local ClanCreatePurchase = RuntimeLib.import(script, script.Parent, "clan-create-purchase").ClanCreatePurchase

local function v1(p1, p2) -- line: 12
    -- upvalues: DeviceUtil (copy), Empty (copy), src (copy), Players (copy), ClanUtil (copy), ClanCreateForm (copy), ClanCreatePurchase (copy)
    local _ = p2.useState
    local v2 = if DeviceUtil.isHoarceKat() then true else p1.store.Clans.hasClanPass or ClanUtil.hasClanPass(Players.LocalPlayer)

    return src.createFragment({
        ClanCreateTab = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            if v2 then src.createElement(ClanCreateForm) else src.createElement(ClanCreatePurchase)
        })
    })
end

return {
    ClanCreateTab = src2.new(src)(v1)
}

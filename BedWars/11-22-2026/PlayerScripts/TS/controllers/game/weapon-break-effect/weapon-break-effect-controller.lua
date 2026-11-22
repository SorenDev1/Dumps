-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsMelees = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-melees").BedwarsMelees
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local WeaponBreakEffect = RuntimeLib.import(script, script.Parent, "weapon-break-effect").WeaponBreakEffect
local DIAMOND_SWORD = ItemType.DIAMOND_SWORD

local function v1(p1) -- line: 15
    -- upvalues: DIAMOND_SWORD (copy)
    return p1 == DIAMOND_SWORD
end

local n1 = -1

for v2, v3 in BedwarsMelees do
    local _ = v2 - 1

    if v3 == DIAMOND_SWORD == true then
        n1 = v2 - 1
        break
    end

    n1 = -1
end

if n1 == -1 then
    n1 = 6
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "WeaponBreakEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2) -- line: 43
    -- upvalues: KnitController (copy)
    KnitController.constructor(p2)
    p2.Name = "WeaponBreakEffectController"
end

function self.KnitStart(p3) -- line: 47
    -- upvalues: default (copy), KnitClient (copy), src (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsMelees (copy), getItemMeta (copy), WeaponBreakEffect (copy), n1 (ref)
    KnitController.KnitStart(p3)
    ClientSyncEvents.ItemAdded:connect(function(p4) -- line: 49
        -- upvalues: p3 (copy), BedwarsMelees (copy), n1 (ref)
        local n2 = -1

        for v6, v7 in BedwarsMelees do
            local _ = v6 - 1

            if v7 == p4.item.Name == true then
                n2 = v6 - 1
                break
            end
        end

        if n2 ~= -1 then
            if n2 < n1 then
                p3.currentWeapon = nil
            else
                p3.currentWeapon = p4.item.Name
            end
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p5) -- line: 72
        -- upvalues: p3 (copy), default (copy), src (copy), Players (copy), getItemMeta (copy), WeaponBreakEffect (copy)
        if p5.entityInstance ~= Players.LocalPlayer.Character or not p3.currentWeapon then
            return nil
        end

        local image = getItemMeta(p3.currentWeapon).image

        if image ~= "" and image then
            local v8 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v8 then
                local v9 = src.mount(src.createElement(WeaponBreakEffect, {
                    WeaponImage = image
                }), v8)

                task.delay(5, function() -- line: 91
                    -- upvalues: v9 (copy), src (copy)
                    src.unmount(v9)
                end)

                return
            end

            default.Warn("WeaponBreakEffectController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
        end

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil

-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SwordTwirlEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SwordTwirlEmoteController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitClient (copy), make (copy), Players (copy), KnitController (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), EmoteType (copy), PlaceUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local SWORD_TWIRL = EmoteType.SWORD_TWIRL
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 39
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 45
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 49
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 52
        -- upvalues: make (copy), Players (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), PlaceUtil (copy)
        p8:GiveTask(p4:handleRightHandItemWithEmote(p5, p6, function(p9) -- line: 53
            -- upvalues: Players (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), PlaceUtil (copy)
            local IRON_DAGGER = ItemType.IRON_DAGGER

            if p9 then
                local v6 = InventoryUtil.getHandItem(p9)

                if v6 and getItemMeta(v6.itemType).sword then
                    return v6.itemType
                end

                local items, v7

                if PlaceUtil.isLobbyServer() then
                    v7 = true
                elseif p9 == Players.LocalPlayer then
                    items = InventoryUtil.getInventory(p9).items

                    local function v8(p10, p11) -- line: 65
                        -- upvalues: getItemMeta (copy)
                        local v9 = getItemMeta(p11.itemType)
                        local v10 = getItemMeta(p10.itemType)

                        if v9.sword and v10.sword and v9.sword.damage > v10.sword.damage then
                            return p11
                        end

                        return p10
                    end

                    if #items == 0 then
                        error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
                    end

                    v7 = false
                else
                    v7 = true
                end

                if v7 then
                    return ItemType.IRON_DAGGER
                end

                IRON_DAGGER = items[1]

                for i = 2, #items do
                    local v11 = items[i]
                    local _ = i - 1
                    local v12 = getItemMeta(v11.itemType)
                    local v13 = getItemMeta(IRON_DAGGER.itemType)

                    if v12.sword and v13.sword and v12.sword.damage > v13.sword.damage then
                        IRON_DAGGER = v11
                    end
                end

                if IRON_DAGGER ~= nil then
                    IRON_DAGGER = IRON_DAGGER.itemType
                end
            end

            return IRON_DAGGER
        end, function(p12) -- line: 94
            -- upvalues: p6 (copy), make (copy)
            CFrame.new((Vector3.new(0, 1.9, 0)))

            local v14 = CFrame.new((Vector3.new(0, -1.9, 0))) * CFrame.Angles(0, 3.141592653589793, 3.141592653589793)
            local t7 = {
                Name = "dagger.001",
                Parent = p6.RightHand
            }

            t7.C0 = CFrame.new((Vector3.new(-0.044, -0.309, -0.004))) * CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966)
            t7.C1 = v14
            t7.Part0 = p6.RightHand
            t7.Part1 = p12
            t7.Enabled = true

            return (make("Motor6D", t7))
        end, {
            name = "animatedDagger"
        }))
    end

    function self.onDisable(_, _, _, _) -- line: 118
    end

    EmoteHandlerController:registerHandler(SWORD_TWIRL, self, true)
end

KnitClient.CreateController(self.new())

return nil

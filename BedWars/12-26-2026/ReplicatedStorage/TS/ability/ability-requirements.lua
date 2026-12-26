-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local VoidKnightBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-knight-balance").VoidKnightBalance
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "alchemist", "alchemist-flask-stage")
local ALCHEMIST_FLASK_STAGE_ATTR, countStagedIngredient, parseAlchemistFlaskStage = v1.ALCHEMIST_FLASK_STAGE_ATTR, v1.countStagedIngredient, v1.parseAlchemistFlaskStage
local BlockKickerKitAttributes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "block-kicker", "block-kicker-kit-attributes").BlockKickerKitAttributes
local SpiritSummonerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-constants").SpiritSummonerBalance
local getArmedTrapCount = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-util").getArmedTrapCount
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute

local function requireItem(p1, p2, p3) -- line: 15
    -- upvalues: Players (copy), InventoryUtil (copy)
    return {
        isMet = function() -- isMet | line: 17
            -- upvalues: p1 (copy), p2 (copy), Players (copy), InventoryUtil (copy)
            return InventoryUtil.hasEnough(Players.LocalPlayer, p1, p2)
        end,
        text = p3
    }
end

local t2 = {
    text = "Arm an explosive trap",
    isMet = function() -- isMet | line: 24
        -- upvalues: Players (copy), getArmedTrapCount (copy), ItemType (copy)
        return getArmedTrapCount(Players.LocalPlayer, ItemType.EXPLOSIVE_TRAP) > 0
    end
}
local t3 = {
    text = "Land first",
    isMet = function(p4) -- isMet | line: 30
        local Humanoid = p4:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:GetState()
        end

        if Humanoid == Enum.HumanoidStateType.Landed then
            return true
        end

        return Humanoid == Enum.HumanoidStateType.Running
    end
}
local t4 = {
    text = "Stomp to get blocks",
    isMet = function(p5) -- isMet | line: 41
        -- upvalues: BlockKickerKitAttributes (copy), GetAttribute (copy)
        local v2 = GetAttribute(p5, BlockKickerKitAttributes.BlockKickerKit_BlockCount)

        if v2 == nil then
            v2 = 0
        end

        return v2 > 0
    end
}
local t5 = {
    text = "Get kills or assists",
    isMet = function() -- isMet | line: 51
        -- upvalues: Players (copy), VoidKnightBalance (copy)
        return Players.LocalPlayer:GetAttribute(VoidKnightBalance.HaltedProgressAttribute) ~= true
    end
}
local t6 = {
    text = "Max spirits reached",
    isMet = function() -- isMet | line: 57
        -- upvalues: Players (copy), SpiritSummonerBalance (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(SpiritSummonerBalance.SPIRIT_COUNT_ATTRIBUTE)

        return type(Attribute) ~= "number" or Attribute < SpiritSummonerBalance.MAX_SPIRITS
    end
}
local SUMMON_STONE = ItemType.SUMMON_STONE
local t7 = {
    text = "Need a Summon Stone"
}
local n1 = 1

function t7.isMet() -- line: 17
    -- upvalues: Players (copy), InventoryUtil (copy), SUMMON_STONE (copy), n1 (copy)
    return InventoryUtil.hasEnough(Players.LocalPlayer, SUMMON_STONE, n1)
end

local t8 = {
    t6,
    t7
}
local Attribute
local v3 = {}

return {
    requireItem = requireItem,
    requireIngredient = function(p6, p7) -- requireIngredient | line: 66
        -- upvalues: Players (copy), ALCHEMIST_FLASK_STAGE_ATTR (copy), countStagedIngredient (copy), parseAlchemistFlaskStage (copy), InventoryUtil (copy), Attribute (ref), v3 (ref)
        return {
            isMet = function() -- isMet | line: 68
                -- upvalues: p6 (copy), Players (copy), ALCHEMIST_FLASK_STAGE_ATTR (copy), countStagedIngredient (copy), parseAlchemistFlaskStage (copy), InventoryUtil (copy), Attribute (ref), v3 (ref)
                local LocalPlayer = Players.LocalPlayer
                local Attribute2 = LocalPlayer:GetAttribute(ALCHEMIST_FLASK_STAGE_ATTR)

                if Attribute2 ~= Attribute then
                    Attribute = Attribute2
                    v3 = parseAlchemistFlaskStage(Attribute2)
                end

                return InventoryUtil.hasEnough(LocalPlayer, p6, countStagedIngredient(v3, p6) + 1)
            end,
            text = p7
        }
    end,
    armedTrapRequirement = t2,
    terraGroundRequirement = t3,
    terraBlockRequirement = t4,
    voidKnightProgressRequirement = t5,
    summonSpiritRequirements = t8
}

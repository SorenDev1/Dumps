-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local StatusEffectCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-category").StatusEffectCategory
local StatusEffectCategoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-category-util").StatusEffectCategoryUtil

return {
    canHitBurningAlly = function(p1, p2) -- canHitBurningAlly | line: 11
        -- upvalues: ProjectileMeta (copy), StatusEffectCategory (copy), StatusEffectCategoryUtil (copy)
        local v1 = ProjectileMeta[p1]

        if v1 ~= nil then
            v1 = v1.canHitBurningAllies
        end

        if v1 then
            return #StatusEffectCategoryUtil.getActive(p2:getInstance(), StatusEffectCategory.FIRE) > 0
        end

        return false
    end
}

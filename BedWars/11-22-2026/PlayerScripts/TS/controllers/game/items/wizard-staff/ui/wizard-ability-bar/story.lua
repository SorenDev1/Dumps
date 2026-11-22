-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local WizardAbilityBarBase = RuntimeLib.import(script, script.Parent, "wizard-ability-bar-base").WizardAbilityBarBase

return function(p1) -- line: 8
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), AbilityId (copy), WizardAbilityBarBase (copy)
    ClientStore:dispatch({
        type = "KitWizardSetAbility",
        ability = AbilityId.LIGHTNING_STRIKE
    })

    local v1 = CreateRoduxApp("WizardAbilityBar", WizardAbilityBarBase, {
        ChangeAbility = function(p2) -- ChangeAbility | line: 14
            -- upvalues: ClientStore (copy)
            ClientStore:dispatch({
                type = "KitWizardSetAbility",
                ability = p2
            })
        end,
        ChangeNextAbility = function() -- ChangeNextAbility | line: 20
            return ""
        end,
        Abilities = {
            AbilityId.LIGHTNING_STRIKE,
            AbilityId.LIGHTNING_STORM
        },
        ExtraAbilities = { AbilityId.SHOCKWAVE }
    }, {}, {
        Parent = p1
    })

    return function() -- line: 28
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end

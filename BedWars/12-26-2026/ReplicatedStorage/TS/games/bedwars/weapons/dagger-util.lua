-- https://lua.expert

local BedWarsDaggers = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-melees").BedWarsDaggers

return {
    isDagger = function(p1) -- isDagger | line: 4
        -- upvalues: BedWarsDaggers (copy)
        return table.find(BedWarsDaggers, p1) ~= nil
    end
}

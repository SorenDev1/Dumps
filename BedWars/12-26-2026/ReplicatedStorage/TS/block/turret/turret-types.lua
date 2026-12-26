-- https://lua.expert

return {
    isTurretBlock = function(p1) -- isTurretBlock | line: 2
        return table.find(p1:GetTags(), "Turret") ~= nil
    end,
    isLitTurretBlock = function(_) -- isLitTurretBlock | line: 5
        return true
    end
}

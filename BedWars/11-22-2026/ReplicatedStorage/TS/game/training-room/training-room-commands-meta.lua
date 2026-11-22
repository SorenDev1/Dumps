-- https://lua.expert

local t1 = {
    [0] = {
        commandName = "/resetDummies",
        commandDescription = "Resets and spawns all dummies back to their original positions"
    },
    [1] = {
        commandName = "/setSpeed [value]",
        commandDescription = "Changes all moving dummy speeds to the desired speed"
    }
}

return {
    getTrainingRoomCommandsMeta = function(p1) -- getTrainingRoomCommandsMeta | line: 12
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    TrainingRoomCommandsMeta = t1
}

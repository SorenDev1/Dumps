-- https://lua.expert

return {
    makeStarterKeysDataProfileData = function() -- makeStarterKeysDataProfileData | line: 2
        return {
            keys = {},
            usedKeys = {}
        }
    end,
    makeStarterKeyProfileData = function() -- makeStarterKeyProfileData | line: 8
        return {
            totalKeysGained = 0,
            totalKeysUsed = 0,
            keyRegenStartTime = nil,
            keys = {}
        }
    end
}

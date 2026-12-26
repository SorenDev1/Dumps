-- https://lua.expert

local t1 = {
    RECOMMENDED = {
        sizeXScale = 0.6,
        backgroundColor3 = Color3.fromRGB(51, 115, 255)
    },
    NEW = {
        sizeXScale = 0.325,
        backgroundColor3 = Color3.fromRGB(100, 255, 100)
    },
    FUN = {
        sizeXScale = 0.325,
        backgroundColor3 = Color3.fromRGB(255, 138, 41)
    },
    FAST = {
        sizeXScale = 0.37,
        backgroundColor3 = Color3.fromRGB(255, 41, 41)
    },
    EVENT = {
        sizeXScale = 0.45,
        backgroundColor3 = Color3.fromRGB(170, 70, 255)
    }
}

return {
    getPlayMenuCardTagMeta = function(p1) -- getPlayMenuCardTagMeta | line: 24
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    PlayMenuCardTags = t1
}

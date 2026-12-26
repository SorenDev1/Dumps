-- https://lua.expert

local t1 = {}

function t1.constructor(p1, p2) -- line: 5
    p1.config = p2
end

function t1.getKit(p3) -- line: 8
    local config = p3.config

    if config ~= nil then
        config = config.kit
    end

    return config
end

local t2 = {}

function t2.constructor(_) -- line: 19
end

return {
    BedwarsShopOverride = t1,
    BedwarsShopFilter = t2
}

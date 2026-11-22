-- https://lua.expert

local t1 = {
    "likes",
    "dislikes",
    "joins"
}
local t2 = {
    "metadata.mapTitle",
    "metadata.mapDescription",
    "metadata.creator",
    "joinCode",
    "mapId"
}
local t3 = {
    "like",
    "dislike",
    "unset"
}
local t4 = {}
local self = setmetatable({}, {
    __index = t4
})

self.DESCENDING = -1
t4[-1] = "DESCENDING"
self.ASCENDING = 1
t4[1] = "ASCENDING"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "PatchMapMetadataDto"
    end
})

self2.__index = self2

function self2.new(...) -- line: 25
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 29
end

return {
    MapBrowserSortFields = t1,
    MapBrowserQueryFields = t2,
    MAP_RATINGS = t3,
    SortPreference = self,
    PatchMapMetadataDto = self2
}

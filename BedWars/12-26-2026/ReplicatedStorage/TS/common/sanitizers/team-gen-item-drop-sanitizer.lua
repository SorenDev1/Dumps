-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "TeamGenItemDropSanitizer"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 14
end

function self.sanitizeOnRetrieve(_, _) -- line: 16
    return nil
end

function self.sanitizeOnStore(_, p5) -- line: 19
    local Attributes = p5:GetAttributes()
    local ItemSkin = Attributes.ItemSkin

    if ItemSkin ~= nil and ItemSkin ~= "" or Attributes.OwnerOnlyUserId ~= nil then
        return false
    end

    for v3, _ in p5:GetAttributes() do
        p5:SetAttribute(v3, nil)
    end

    for _, v4 in p5:GetTags() do
        p5:RemoveTag(v4)
    end

    p5.CFrame = CFrame.new((Vector3.new(0, 1E+08, 0)))
    p5.Anchored = true

    local BodyForce = p5:FindFirstChildOfClass("BodyForce")

    if BodyForce then
        BodyForce.Force = Vector3.new(0, 0, 0)
    end

    return true
end

return {
    TeamGenItemDropSanitizer = self
}

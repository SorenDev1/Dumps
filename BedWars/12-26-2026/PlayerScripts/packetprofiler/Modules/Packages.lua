-- https://lua.expert

local ParentParent = script.Parent.Parent
local Packages = ParentParent:FindFirstChild("Packages")

return {
    Directory = Packages or ParentParent.Parent,
    IsPlugin = Packages ~= nil
}

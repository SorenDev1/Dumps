-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local Component, KnitClient = src.Component, src.KnitClient
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "ComponentController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ComponentController"
end

function self.KnitStart(_) -- line: 28
    -- upvalues: RuntimeLib (copy), default (copy), Component (copy), inspect (copy)
    local elapsed = os.clock()
    local Parent = script.Parent

    if Parent ~= nil then
        Parent = Parent.Parent

        if Parent ~= nil then
            Parent = Parent.Parent

            if Parent ~= nil then
                Parent = Parent:WaitForChild("components", 10)
            end
        end
    end

    if not Parent then
        default.Warn("[ComponentController] Timed out waiting for the components folder")
        error("No components folder")
    end

    local n1 = 0

    for _, descendant in Parent:GetDescendants() do
        RuntimeLib.try(function() -- line: 48
            -- upvalues: n1 (ref), descendant (copy), RuntimeLib (copy), Component (copy)
            if not descendant:IsA("ModuleScript") then
                return RuntimeLib.TRY_CONTINUE
            end

            local v3 = string.find(descendant.Name, "-component")
            local v4, Tag, v5

            if v3 == 0 then
                v5 = true
            elseif v3 == v3 and v3 then
                v4 = require(descendant)
                Tag = v4.Tag

                if Tag == "" or not Tag then
                    Tag = descendant.Name
                end

                v5 = false
            else
                v5 = true
            end

            if v5 then
                return RuntimeLib.TRY_CONTINUE
            end

            Component.new(Tag, v4)
            n1 += 1
        end, function(p3) -- line: 63
            -- upvalues: inspect (copy)
            print("[Knit Client]: Error registering component:", inspect(p3))
        end)
    end

    local v7 = math.floor(os.clock() - elapsed)

    print("[Knit Client]: Registered " .. tostring(n1) .. " components in " .. tostring(v7) .. "ms")
end

return {
    ComponentController = KnitClient.CreateController(self.new())
}

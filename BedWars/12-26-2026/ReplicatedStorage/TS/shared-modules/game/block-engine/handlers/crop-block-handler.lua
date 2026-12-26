-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, BlockHandler = out.BlockEngine, out.BlockHandler
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "CropBlockHandler"
    end,
    __index = BlockHandler
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 23
    -- upvalues: BlockHandler (copy)
    BlockHandler.constructor(p1, ...)
end

function self.place(p2, p3, p4, _) -- line: 26
    -- upvalues: BlockEngine (copy)
    local v3 = p2:createNewInstance(p4)

    v3.CFrame = CFrame.new(BlockEngine:getWorldPosition(p3))

    return v3
end

function self.destroy(_, p7) -- line: 31
    p7:Destroy()
end

function self.createNewInstance(p8, _) -- line: 34
    -- upvalues: make (copy), Workspace (copy), BLOCK_SIZE (copy)
    local v4 = make("Part", {
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        Name = p8:getBlockType(),
        Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE),
        CFrame = CFrame.new((Vector3.new(0, 0, 0)))
    })

    v4.Parent = Workspace

    local v5 = make("Part", {
        Name = "Soil",
        CastShadow = false,
        Anchored = false,
        CanCollide = true,
        Size = Vector3.new(BLOCK_SIZE, 0.2, BLOCK_SIZE),
        CFrame = CFrame.new((Vector3.new(0, -1.45, 0))),
        Material = Enum.Material.Sand,
        Color = Color3.fromRGB(85, 63, 48)
    })

    v5.Parent = v4
    make("WeldConstraint", {
        Part0 = v5,
        Part1 = v4,
        Parent = v5
    })
    v4.Parent = nil

    return v4
end

return {
    CropBlockHandler = self
}

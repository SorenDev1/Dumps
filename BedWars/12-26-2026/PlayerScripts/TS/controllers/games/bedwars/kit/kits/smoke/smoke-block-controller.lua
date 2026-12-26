-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "SmokeBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SmokeBlockController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: WatchCollectionTag (copy), make (copy), KnitController (copy), images (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("smoke_block", function(p3) -- line: 31
        -- upvalues: p2 (copy), make (copy), images (copy)
        for _, v3 in Enum.NormalId:GetEnumItems() do
            make("Texture", {
                StudsPerTileU = 3,
                StudsPerTileV = 3,
                Parent = p3,
                Face = v3,
                Texture = images.kits.smoke.smoke_block_particle_texture
            })
        end

        for _, child in p3:GetChildren() do
            if child:IsA("Texture") then
                p2:handleTexture(p3, child)
            end
        end

        p3.ChildAdded:Connect(function(p4) -- line: 47
            -- upvalues: p3 (copy), p2 (copy)
            if p4:IsA("Texture") then
                p2:handleTexture(p3, p4)
            end
        end)
    end)
end

function self.handleTexture(_, _, p7) -- line: 54
    -- upvalues: TweenService (copy), Workspace (copy)
    local v4 = Workspace:GetServerTimeNow() % 3
    local v5 = v4

    p7.OffsetStudsU = v4
    task.spawn(function() -- line: 57
        -- upvalues: p7 (copy), v5 (ref), TweenService (copy)
        while p7.Parent do
            local v6 = TweenService:Create(p7, TweenInfo.new(3, Enum.EasingStyle.Linear), {
                OffsetStudsU = v5 + 3
            })

            v6:Play()
            v6.Completed:Wait()
            v5 += 3
        end
    end)
end

KnitClient.CreateController(self.new())

return nil

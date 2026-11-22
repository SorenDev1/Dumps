-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "WhirlwindEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "WhirlwindEffectController"
    p1.whirlwindBlocksMap = {}
    p1.activeWhirlwinds = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("WhirlwindEffect", function(p3) -- line: 37
        -- upvalues: p2 (copy)
        p2:initializeWhirlwindBlock(p3.id, p3.blockType, p3.startPosition, p3.originPart)
    end)
end

self.initializeWhirlwindBlock = RuntimeLib.async(function(p4, p5, p6, p7, p8) -- line: 41
    -- upvalues: MapUtil (copy)
    local v4 = MapUtil.getOrCreate(p4.whirlwindBlocksMap, p5, {})

    table.insert(v4, {
        duration = 0,
        elapsedTime = 0,
        travelling = true,
        debris = p4:getDebrisBlock(p6, p7),
        originPart = p8,
        offset = Vector3.new(math.random(-5, 5), math.random(-10, 20), math.random(-5, 5)),
        circleOffset = math.random(0, 100)
    })

    if #v4 > 60 then
        local v7 = table.remove(v4, 1)

        if v7 then
            p4:destroyDebris(v7.debris)
        end
    end

    local activeWhirlwinds = p4.activeWhirlwinds

    if table.find(activeWhirlwinds, p5) == nil then
        p4:activateWhirlwind(p5)
    end

    return true
end)

function self.activateWhirlwind(p9, p10) -- line: 67
    -- upvalues: MapUtil (copy), RunService (copy)
    table.insert(p9.activeWhirlwinds, p10)
    RunService.Heartbeat:Connect(function(p11) -- line: 73
        -- upvalues: p9 (copy), p10 (copy), MapUtil (copy)
        for _, v8 in (MapUtil.getOrCreate(p9.whirlwindBlocksMap, p10, {})) do
            v8.elapsedTime += p11

            local originPartPosition = v8.originPart.Position
            local v15 = Vector3.new(math.sin((v8.elapsedTime + v8.circleOffset) * 3) * 10, math.cos((v8.elapsedTime + v8.circleOffset) * 5) * 5, math.cos((v8.elapsedTime + v8.circleOffset) * 3) * 10)
            local offset = v8.offset
            local v16 = originPartPosition + v15 + offset

            if v8.travelling then
                v8.debris:PivotTo(CFrame.new(v8.debris.Position:Lerp(v16, 0.1)))

                if (v8.debris.Position - v16).Magnitude < 1 then
                    v8.travelling = false
                end
            else
                v8.debris:PivotTo(CFrame.new(v16))
            end

            local v17 = CFrame.new(v8.debris.Position)
            local v18 = CFrame.Angles(v8.elapsedTime, v8.elapsedTime * 3, v8.elapsedTime)

            v8.debris.CFrame = v17 * v18
        end
    end)
end

function self.getDebrisBlock(_, p13, p14) -- line: 95
    -- upvalues: make (copy), Workspace (copy), getItemMeta (copy)
    local v19 = make("Part", {
        Name = "blockDebris",
        Size = Vector3.new(3, 3, 3),
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        CastShadow = false,
        Anchored = true,
        Position = p14,
        Parent = Workspace
    })
    local block = getItemMeta(p13).block

    if block ~= nil then
        block = block.greedyMesh

        if block ~= nil then
            block = block.textures
        end
    end

    if block then
        make("Texture", {
            Name = "Top",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Top,
            Texture = block[1],
            Parent = v19
        })
        make("Texture", {
            Name = "Bottom",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Bottom,
            Texture = if #block == 1 then block[1] else block[2],
            Parent = v19
        })
        make("Texture", {
            Name = "Left",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Left,
            Texture = if #block == 1 then block[1] else block[3],
            Parent = v19
        })
        make("Texture", {
            Name = "Front",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Front,
            Texture = if #block == 1 then block[1] else block[4],
            Parent = v19
        })
        make("Texture", {
            Name = "Right",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Right,
            Texture = if #block == 1 then block[1] else block[5],
            Parent = v19
        })
        make("Texture", {
            Name = "Back",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Back,
            Texture = if #block == 1 then block[1] else block[6],
            Parent = v19
        })
    end

    return v19
end

self.destroyDebris = RuntimeLib.async(function(_, p16) -- line: 168
    -- upvalues: Linear (copy), default (copy)
    local Children = p16:GetChildren()

    p16.Transparency = 1
    default(0.1, Linear, function(p17) -- line: 171
        -- upvalues: Children (copy)
        for _, v21 in Children do
            if v21:IsA("Texture") then
                v21.Transparency = p17
            end
        end
    end)
    task.delay(0.5, function() -- line: 178
        -- upvalues: p16 (copy)
        p16:Destroy()
    end)
end)
KnitClient.CreateController(self.new())

return nil

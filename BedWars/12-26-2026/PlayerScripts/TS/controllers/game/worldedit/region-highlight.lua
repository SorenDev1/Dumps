-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "RegionHighlight"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 17
    p1.extraSizeIncrement = 0

    local v3 = if p4 == nil then p4 else p4.extraSizeIncrement

    if v3 ~= 0 and v3 == v3 and v3 then
        local v4 = if p4 ~= nil then p4.extraSizeIncrement else p4

        p1.extraSizeIncrement = v4
    end

    local v5 = p1:create(p2, p3, p4)
    local part, selectionBox, decals = v5.part, v5.selectionBox, v5.decals

    p1.part = part
    p1.selectionBox = selectionBox
    p1.decals = decals
end

function self.updateRegion(p5, p6, p7) -- line: 38
    p5.part.Size = p5:getRegionSize(p6, p7)
    p5.part.Position = p5:getRegionCenter(p6, p7)
end

function self.getPart(p8) -- line: 42
    return p8.part
end

function self.getSelectionBox(p9) -- line: 45
    return p9.selectionBox
end

function self.enable(p10) -- line: 48
    p10.selectionBox.Visible = true

    local decals = p10.decals

    local function v6(p11) -- line: 51
        p11.Transparency = 0

        return p11.Transparency
    end

    for v7, v8 in decals do
        local _ = v7 - 1

        v8.Transparency = 0

        local _ = v8.Transparency
    end
end

function self.disable(p12) -- line: 59
    p12.selectionBox.Visible = false

    local decals = p12.decals

    local function v9(p13) -- line: 62
        p13.Transparency = 1

        return p13.Transparency
    end

    for v10, v11 in decals do
        local _ = v10 - 1

        v11.Transparency = 1

        local _ = v11.Transparency
    end
end

function self.destroy(p14) -- line: 70
    p14.part:Destroy()
    p14.selectionBox:Destroy()
end

function self.create(p15, p16, p17, p18) -- line: 74
    -- upvalues: make (copy), Workspace (copy)
    local v12 = if p18 == nil then p18 else p18.name

    if v12 == nil then
        v12 = "HighlightBox"
    end

    local t4 = {
        Name = v12,
        Size = p15:getRegionSize(p16, p17),
        Position = p15:getRegionCenter(p16, p17),
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = Workspace
    }

    t4.Transparency = 1
    p15.part = make("Part", t4)

    local t5 = {
        Name = "SelectionBox",
        SurfaceTransparency = 0.7,
        LineThickness = 0.04,
        Transparency = 0.3,
        Adornee = p15.part,
        Parent = p15.part,
        Color3 = Color3.fromRGB(255, 46, 242),
        SurfaceColor3 = Color3.fromRGB(158, 0, 172)
    }
    local v13 = if p18 == nil then p18 else p18.selectionBox

    if type(v13) == "table" then
        for v14, v15 in v13 do
            t5[v14] = v15
        end
    end

    p15.selectionBox = make("SelectionBox", t5)

    local t6 = {}
    local v16 = p18 and p18.decalTexture

    if v16 ~= "" and v16 then
        local EnumItems = Enum.NormalId:GetEnumItems()

        local function v17(p19) -- line: 119
            -- upvalues: p15 (copy), p18 (copy), t6 (copy), make (copy)
            local t7 = {
                Transparency = 0.5,
                Name = "HighlightDecal" .. p19.Name,
                Face = p19,
                Texture = p18.decalTexture
            }
            local v18 = p18

            if p18 ~= nil then
                v18 = p18.selectionBox

                if v18 ~= nil then
                    v18 = v18.Color3
                end
            end

            t7.Color3 = if v18 == nil then Color3.fromRGB(255, 255, 255) else v18
            t7.Parent = p15.part
            table.insert(t6, (make("Decal", t7)))
        end

        for v20, v21 in EnumItems do
            v17(v21, v20 - 1, EnumItems)
        end
    end

    p15.decals = t6

    return {
        part = p15.part,
        selectionBox = p15.selectionBox,
        decals = p15.decals
    }
end

function self.getRegionSize(p20, p21, p22) -- line: 154
    return (Vector3.new(math.abs(p22.X - p21.X) + p20.extraSizeIncrement, math.abs(p22.Y - p21.Y) + p20.extraSizeIncrement, math.abs(p22.Z - p21.Z) + p20.extraSizeIncrement))
end

function self.getRegionCenter(_, p24, p25) -- line: 160
    return (p25 + p24) / 2
end

return {
    RegionHighlight = self
}
